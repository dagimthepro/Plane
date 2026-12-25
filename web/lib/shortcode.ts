// The short code people copy instead of the whole long build code. It is the build's eight-character id. The script's Import takes it (or the build's
// link) and loads the rest from here, so there is nothing huge to copy or paste. Kept in step with FIX.webId in the script (src/76_website.lua).

/** The short code to show and copy for a build. */
export const shortCode = (id: string): string => id.toUpperCase();

/** The build id hidden in what someone pasted — the bare code, `#code`, `SKY-code`, or a `/b/<code>` link — or null if it is not one of those (then it is a full code). Anchored, so a full build code never looks like a short one. */
export function shortId(text: string): string | null {
  const t = (text ?? "").trim();
  if (t.length > 300) return null;
  const link = t.match(/\/b\/([0-9a-fA-F]{8})\b/);
  if (link) return link[1].toUpperCase();
  const bare = t.match(/^(?:#|sky[-_ ]?)?([0-9a-fA-F]{8})$/i);
  return bare ? bare[1].toUpperCase() : null;
}
