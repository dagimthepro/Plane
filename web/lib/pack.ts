// Several files in one: the length of the list, the list ([name, length] each), then the files one after the other.
export function pack(files: Record<string, Buffer>): Buffer {
  const names = Object.keys(files), head = Buffer.from(JSON.stringify(names.map((n) => [n, files[n].length]))), size = Buffer.alloc(4);
  size.writeUInt32LE(head.length);
  return Buffer.concat([size, head, ...names.map((n) => files[n])]);
}
export function unpack(b: Buffer): Record<string, Buffer> {
  let at = 4 + b.readUInt32LE(0);
  const out: Record<string, Buffer> = {};
  for (const [name, length] of JSON.parse(b.toString("utf8", 4, at)) as [string, number][]) { out[name] = b.subarray(at, at + length); at += length; }
  if (at !== b.length) throw new Error("A file of this build is damaged.");
  return out;
}
