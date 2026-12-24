export const SITE = "https://skyprint-builds.vercel.app";
export const REPO = "https://github.com/dagimthepro/Plane";
export const LOADSTRING = 'loadstring(game:HttpGet("https://raw.githubusercontent.com/dagimthepro/Plane/main/Skyprint.lua"))()';
export const picture = (id: string, rev: string, view: "a" | "b" | "s") => `/pic/${id}-${rev}-${view}.webp`;
export const codeUrl = (id: string, rev?: string) => `/api/builds/${id}/code${rev ? `?rev=${rev}` : ""}`;
export const number = (n: number) => n.toLocaleString("en-US");
export const hex = (c: number) => "#" + c.toString(16).padStart(6, "0");
