"use client";
/** Hands the server over to Roblox. (Browsers only allow that after a click.) */
export function Join({ app }: { app: string }) {
  return (
    <>
      <p><a className="main" href={app}>Open Roblox</a></p>
      <p>Your browser asks whether it may open Roblox. If you land in another server, that one was full or is gone already.</p>
    </>
  );
}
