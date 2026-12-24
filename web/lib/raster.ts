// Draws a build to a picture without a graphics card (the website makes its pictures with this when a build is uploaded).
// One pass fills depth, turn and colour of every pixel, a second one from the light gives the shadows, then every pixel is lit.
import type { Parts, View } from "./assemble.ts";
import type { Shape } from "./shapes.ts";

export type Picture = { width: number; height: number; rgba: Uint8Array };
const LINEAR = Float32Array.from({ length: 256 }, (_, i) => { const c = i / 255; return c <= 0.04045 ? c / 12.92 : ((c + 0.055) / 1.055) ** 2.4; });
const toSrgb = (v: number) => (v <= 0 ? 0 : v >= 1 ? 255 : Math.round(255 * (v <= 0.0031308 ? v * 12.92 : 1.055 * v ** (1 / 2.4) - 0.055)));
/** keeps shading in the whites and lifts the darks a little */
const tone = (v: number) => { const x = v * 1.45; return (x * (1 + x / 7.5)) / (1 + x); };

type Camera = { o: number[]; r: number[]; u: number[]; f: number[]; /** size of a pixel at depth 1 (0 = parallel rays) */ kx: number; ky: number; w: number; h: number; flat: boolean };
type Layer = { iz: Float32Array; normal?: Int8Array; part?: Uint32Array };

/** Fills a layer with the parts that `use` lets through. Depth is kept as 1/distance (bigger = nearer), or -distance for parallel rays. */
function fill(p: Parts, shape: (id: number) => Shape, cam: Camera, to: Layer, use: (i: number) => boolean, behind?: Float32Array) {
  const { w, h } = cam, { iz, normal, part } = to, [ox, oy, oz] = cam.o;
  let sx = new Float32Array(0), sy = sx, sz = sx, nn = sx;
  for (let i = 0; i < p.n; i++) {
    if (!use(i)) continue;
    const s = shape(p.shape[i]), count = s.pos.length / 3, m = p.m, a = i * 12;
    if (sx.length < count) { sx = new Float32Array(count); sy = new Float32Array(count); sz = new Float32Array(count); nn = new Float32Array(count * 3); }
    // corner = turn * place + move, seen from the camera
    const e: number[] = [];
    for (const ax of [cam.r, cam.u, cam.f]) {
      for (let c = 0; c < 3; c++) e.push(ax[0] * m[a + c] + ax[1] * m[a + 4 + c] + ax[2] * m[a + 8 + c]);
      e.push(ax[0] * (m[a + 3] - ox) + ax[1] * (m[a + 7] - oy) + ax[2] * (m[a + 11] - oz));
    }
    let x0 = Infinity, x1 = -Infinity, y0 = Infinity, y1 = -Infinity, near = Infinity;
    for (let k = 0; k < count; k++) {
      const x = s.pos[k * 3], y = s.pos[k * 3 + 1], z = s.pos[k * 3 + 2], vz = e[8] * x + e[9] * y + e[10] * z + e[11], q = cam.flat ? 1 : 1 / vz;
      const px = w / 2 + ((e[0] * x + e[1] * y + e[2] * z + e[3]) * q) / cam.kx, py = h / 2 - ((e[4] * x + e[5] * y + e[6] * z + e[7]) * q) / cam.ky;
      sx[k] = px; sy[k] = py; sz[k] = cam.flat ? -vz : q;
      if (vz < near) near = vz;
      if (px < x0) x0 = px; if (px > x1) x1 = px; if (py < y0) y0 = py; if (py > y1) y1 = py;
    }
    if ((!cam.flat && near < 0.05) || x1 < 0 || y1 < 0 || x0 > w || y0 > h) continue;
    if (normal) {
      const c0 = m[a] ** 2 + m[a + 4] ** 2 + m[a + 8] ** 2 || 1, c1 = m[a + 1] ** 2 + m[a + 5] ** 2 + m[a + 9] ** 2 || 1, c2 = m[a + 2] ** 2 + m[a + 6] ** 2 + m[a + 10] ** 2 || 1;
      for (let k = 0; k < count; k++) {
        const x = s.nor[k * 3] / c0, y = s.nor[k * 3 + 1] / c1, z = s.nor[k * 3 + 2] / c2;
        const gx = m[a] * x + m[a + 1] * y + m[a + 2] * z, gy = m[a + 4] * x + m[a + 5] * y + m[a + 6] * z, gz = m[a + 8] * x + m[a + 9] * y + m[a + 10] * z, l = 1 / (Math.sqrt(gx * gx + gy * gy + gz * gz) || 1);
        nn[k * 3] = gx * l; nn[k * 3 + 1] = gy * l; nn[k * 3 + 2] = gz * l;
      }
    }
    for (let t = 0; t < count; t += 3) {
      const ax = sx[t], ay = sy[t], bx = sx[t + 1], by = sy[t + 1], cx = sx[t + 2], cy = sy[t + 2];
      const area = (bx - ax) * (cy - ay) - (cx - ax) * (by - ay);
      if (area === 0 || (area > 0 && s.solid && normal)) continue; // (looks away; y runs down here)
      const minX = Math.max(0, Math.ceil(Math.min(ax, bx, cx) - 0.5)), maxX = Math.min(w - 1, Math.floor(Math.max(ax, bx, cx) - 0.5));
      const minY = Math.max(0, Math.ceil(Math.min(ay, by, cy) - 0.5)), maxY = Math.min(h - 1, Math.floor(Math.max(ay, by, cy) - 0.5));
      if (minX > maxX || minY > maxY) continue;
      const inv = 1 / area, az = sz[t], bz = sz[t + 1], cz = sz[t + 2];
      // weights of b and c change by the same step from pixel to pixel
      const ubx = -(cy - ay) * -inv, uby = -(cx - ax) * inv, ucx = -(by - ay) * inv, ucy = (bx - ax) * inv;
      let rb = ((minX + 0.5 - ax) * (cy - ay) - (cx - ax) * (minY + 0.5 - ay)) * inv, rc = ((bx - ax) * (minY + 0.5 - ay) - (minX + 0.5 - ax) * (by - ay)) * inv;
      for (let y = minY; y <= maxY; y++, rb += uby, rc += ucy) {
        let wb = rb, wc = rc, o = y * w + minX;
        for (let x = minX; x <= maxX; x++, o++, wb += ubx, wc += ucx) {
          if (wb < -1e-6 || wc < -1e-6 || wb + wc > 1 + 1e-6) continue;
          const z = az + (bz - az) * wb + (cz - az) * wc;
          if (z <= iz[o] || (behind && z <= behind[o])) continue;
          iz[o] = z;
          if (normal) {
            const wa = 1 - wb - wc, q = t * 3, sign = area > 0 ? -127 : 127;
            normal[o * 3] = (nn[q] * wa + nn[q + 3] * wb + nn[q + 6] * wc) * sign;
            normal[o * 3 + 1] = (nn[q + 1] * wa + nn[q + 4] * wb + nn[q + 7] * wc) * sign;
            normal[o * 3 + 2] = (nn[q + 2] * wa + nn[q + 5] * wb + nn[q + 8] * wc) * sign;
            part![o] = i;
          }
        }
      }
    }
  }
}

/** how the materials of the catalog shine: strength and sharpness of the highlight, own light */
const SHINE: Record<string, [number, number, number]> = {
  Plastic: [0.1, 18, 0], SmoothPlastic: [0.22, 40, 0], Metal: [0.35, 30, 0], DiamondPlate: [0.35, 30, 0], Foil: [0.6, 60, 0], Neon: [0, 1, 1], Glass: [0.7, 80, 0], Ice: [0.5, 60, 0],
  Rubber: [0.05, 8, 0], Wood: [0.05, 10, 0], WoodPlanks: [0.05, 10, 0], Slate: [0.04, 8, 0], Fabric: [0, 1, 0], Leather: [0.08, 14, 0],
};

export function draw(p: Parts, shape: (id: number) => Shape, mats: string[], view: View, width: number, height: number): Picture {
  const S = 2, w = width * S, h = height * S, N = w * h;
  const sub = (a: number[], b: number[]) => [a[0] - b[0], a[1] - b[1], a[2] - b[2]], len = (a: number[]) => Math.hypot(a[0], a[1], a[2]) || 1, unit = (a: number[]) => { const l = len(a); return [a[0] / l, a[1] / l, a[2] / l]; };
  const cross = (a: number[], b: number[]) => [a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0]];
  const f = unit(sub(view.target, view.eye)), r = unit(cross(f, [0, 1, 0])), u = cross(r, f), tan = Math.tan((view.fov * Math.PI) / 360);
  const cam: Camera = { o: view.eye, r, u, f, kx: (2 * tan) / h, ky: (2 * tan) / h, w, h, flat: false };
  const solid: Layer = { iz: new Float32Array(N), normal: new Int8Array(N * 3), part: new Uint32Array(N) };
  fill(p, shape, cam, solid, (i) => p.alpha[i] >= 250);
  let glass: Layer | undefined;
  for (let i = 0; i < p.n; i++) if (p.alpha[i] && p.alpha[i] < 250) { glass = { iz: new Float32Array(N), normal: new Int8Array(N * 3), part: new Uint32Array(N) }; fill(p, shape, cam, glass, (k) => p.alpha[k] > 0 && p.alpha[k] < 250, solid.iz); break; }

  // the sun stands to the upper left of the viewer
  const L = unit([-r[0] * 0.62 + u[0] * 0.2 - f[0] * 0.42, 0.86, -r[2] * 0.62 + u[2] * 0.2 - f[2] * 0.42]);
  const lr = unit(cross([0, 1, 0], L)), lu = cross(L, lr);
  let a0 = Infinity, a1 = -Infinity, b0 = Infinity, b1 = -Infinity;
  for (let i = 0; i < p.n; i++) {
    if (!p.alpha[i]) continue;
    const q = i * 12, c = [p.m[q + 3], p.m[q + 7], p.m[q + 11]], x = c[0] * lr[0] + c[1] * lr[1] + c[2] * lr[2], y = c[0] * lu[0] + c[1] * lu[1] + c[2] * lu[2];
    let e = 0; for (let k = 0; k < 12; k++) if (k % 4 < 3) e += p.m[q + k] ** 2;
    e = Math.sqrt(e) / 2;
    a0 = Math.min(a0, x - e); a1 = Math.max(a1, x + e); b0 = Math.min(b0, y - e); b1 = Math.max(b1, y + e);
  }
  const SM = 1536, texel = Math.max(a1 - a0, b1 - b0, 1) / SM, shadow = new Float32Array(SM * SM).fill(-Infinity), am = (a0 + a1) / 2, bm = (b0 + b1) / 2;
  const sun: Camera = { o: [lr[0] * am + lu[0] * bm, lr[1] * am + lu[1] * bm, lr[2] * am + lu[2] * bm], r: lr, u: lu, f: [-L[0], -L[1], -L[2]], kx: texel, ky: texel, w: SM, h: SM, flat: true };
  fill(p, shape, sun, { iz: shadow }, (i) => p.alpha[i] >= 250);

  const lit = new Float32Array(N * 3), cover = new Float32Array(N), shine = mats.map((m) => SHINE[m] ?? SHINE.Plastic);
  const DISK = Array.from({ length: 9 }, (_, i) => { const a = i * 2.39996, d = Math.sqrt((i + 0.6) / 9); return [Math.cos(a) * d, Math.sin(a) * d]; });
  const out = [0, 0, 0];
  const light = (o: number, layer: Layer, x: number, y: number) => {
    const i = layer.part![o], z = 1 / layer.iz[o], vx = (x + 0.5 - w / 2) * cam.kx, vy = (h / 2 - y - 0.5) * cam.ky;
    const wx = view.eye[0] + (f[0] + r[0] * vx + u[0] * vy) * z, wy = view.eye[1] + (f[1] + r[1] * vx + u[1] * vy) * z, wz = view.eye[2] + (f[2] + r[2] * vx + u[2] * vy) * z;
    let nx = layer.normal![o * 3], ny = layer.normal![o * 3 + 1], nz = layer.normal![o * 3 + 2];
    const nl = 1 / (Math.hypot(nx, ny, nz) || 1); nx *= nl; ny *= nl; nz *= nl;
    let ex = view.eye[0] - wx, ey = view.eye[1] - wy, ez = view.eye[2] - wz; const el = 1 / Math.hypot(ex, ey, ez); ex *= el; ey *= el; ez *= el;
    const nv = Math.max(0, nx * ex + ny * ey + nz * ez), ndl = nx * L[0] + ny * L[1] + nz * L[2], [ks, sharp, own] = shine[p.mat[i]] ?? shine[0];
    let sunny = 0;
    if (ndl > 0) {
      // (looked up a little off the surface, so that a face does not shade itself)
      const off = 0.06 + texel * 1.6, qx = wx + nx * off, qy = wy + ny * off, qz = wz + nz * off;
      const su = SM / 2 + (qx * lr[0] + qy * lr[1] + qz * lr[2] - am) / texel, sv = SM / 2 - (qx * lu[0] + qy * lu[1] + qz * lu[2] - bm) / texel, sd = qx * L[0] + qy * L[1] + qz * L[2] + 0.05;
      const jx = x & 1 ? 0.5 : -0.5, jy = y & 1 ? 0.5 : -0.5;
      for (let k = 0; k < 4; k++) {
        const tx = Math.floor(su + jx + (k & 1 ? 1 : -1)), ty = Math.floor(sv + jy + (k & 2 ? 1 : -1));
        if (tx < 0 || ty < 0 || tx >= SM || ty >= SM || shadow[ty * SM + tx] <= sd) sunny += 0.25;
      }
    }
    // how much of the surroundings is hidden by near parts
    let hidden = 0;
    const R = 3.4, reach = Math.min(60, Math.max(5, R / z / cam.kx)), spin = ((x & 1) * 2 + (y & 1)) * 0.7, cs = Math.cos(spin), sn = Math.sin(spin);
    for (const [dx, dy] of DISK) {
      const qx = Math.round(x + (dx * cs - dy * sn) * reach), qy = Math.round(y + (dx * sn + dy * cs) * reach);
      if (qx < 0 || qy < 0 || qx >= w || qy >= h) continue;
      const qi = solid.iz[qy * w + qx];
      if (!qi) continue;
      const qz = 1 / qi, gx = (qx + 0.5 - w / 2) * cam.kx, gy = (h / 2 - qy - 0.5) * cam.ky;
      const hx = view.eye[0] + (f[0] + r[0] * gx + u[0] * gy) * qz - wx, hy = view.eye[1] + (f[1] + r[1] * gx + u[1] * gy) * qz - wy, hz = view.eye[2] + (f[2] + r[2] * gx + u[2] * gy) * qz - wz;
      const d2 = hx * hx + hy * hy + hz * hz + 0.01, c = (hx * nx + hy * ny + hz * nz) / Math.sqrt(d2) - 0.12;
      if (c > 0) hidden += c / (1 + (d2 / (R * R)) * 2.5);
    }
    const open = Math.max(0.18, 1 - (hidden / DISK.length) * 2.6);
    const sky = 0.5 + 0.5 * ny, rgb = p.color[i], day = 1.75 * Math.max(0, ndl) * sunny, rim = (1 - nv) ** 3 * 0.22 * (0.4 + 0.6 * sky) * open;
    let hx = L[0] + ex, hy = L[1] + ey, hz = L[2] + ez; const hl = 1 / Math.hypot(hx, hy, hz); hx *= hl; hy *= hl; hz *= hl;
    const gloss = sunny ? ks * Math.max(0, nx * hx + ny * hy + nz * hz) ** sharp * sunny * 1.6 : 0;
    for (let c = 0; c < 3; c++) {
      const base = LINEAR[(rgb >> (16 - c * 8)) & 255], ambient = (c === 0 ? 0.3 + 0.3 * sky : c === 1 ? 0.33 + 0.36 * sky : 0.4 + 0.45 * sky) * open, warm = c === 0 ? 1 : c === 1 ? 0.965 : 0.9;
      out[c] = own ? base * 1.15 + 0.04 : base * (ambient + day * warm) + gloss * warm + rim * (c === 0 ? 0.55 : c === 1 ? 0.8 : 1) * (0.35 + 0.65 * base);
    }
  };
  for (let y = 0; y < h; y++) for (let x = 0; x < w; x++) {
    const o = y * w + x, has = solid.iz[o] > 0;
    if (has) {
      light(o, solid, x, y);
      // thin darker lines where the surface breaks
      let line = 1;
      const z = 1 / solid.iz[o], limit = 0.35 + z * cam.kx * 6;
      for (let k = 0; k < 2; k++) {
        const q = k ? o + w : o + 1;
        if (k ? y + 1 >= h : x + 1 >= w) continue;
        const qi = solid.iz[q];
        if (!qi) continue;
        const dn = solid.normal![o * 3] * solid.normal![q * 3] + solid.normal![o * 3 + 1] * solid.normal![q * 3 + 1] + solid.normal![o * 3 + 2] * solid.normal![q * 3 + 2];
        const facing = Math.abs(solid.normal![o * 3] * f[0] + solid.normal![o * 3 + 1] * f[1] + solid.normal![o * 3 + 2] * f[2]) / 127;
        if (dn < 11500 && solid.part![o] !== solid.part![q]) line = 0.72;
        else if (Math.abs(1 / qi - z) > limit / Math.max(0.15, facing)) line = 0.62;
      }
      for (let c = 0; c < 3; c++) lit[o * 3 + c] = out[c] * line;
      cover[o] = 1;
    }
    if (glass && glass.iz[o] > 0) {
      const a = p.alpha[glass.part![o]] / 255;
      light(o, glass, x, y);
      for (let c = 0; c < 3; c++) lit[o * 3 + c] = lit[o * 3 + c] * (1 - a) + out[c] * a;
      cover[o] = cover[o] * (1 - a) + a;
    }
  }
  const rgba = new Uint8Array(width * height * 4);
  for (let y = 0; y < height; y++) for (let x = 0; x < width; x++) {
    let R = 0, G = 0, B = 0, A = 0;
    for (let k = 0; k < 4; k++) { const o = (y * S + (k >> 1)) * w + x * S + (k & 1); R += lit[o * 3]; G += lit[o * 3 + 1]; B += lit[o * 3 + 2]; A += cover[o]; }
    if (!A) continue;
    const q = (y * width + x) * 4;
    R = tone(R / A); G = tone(G / A); B = tone(B / A);
    const grey = R * 0.21 + G * 0.72 + B * 0.07, more = 1.16; // (the tone curve takes a little colour away)
    rgba[q] = toSrgb(grey + (R - grey) * more); rgba[q + 1] = toSrgb(grey + (G - grey) * more); rgba[q + 2] = toSrgb(grey + (B - grey) * more); rgba[q + 3] = Math.round((A / 4) * 255);
  }
  return { width, height, rgba };
}
