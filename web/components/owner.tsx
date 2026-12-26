"use client";
// Setting up the Discord bot, step by step. Only the owner of the website gets in.
import { useCallback, useEffect, useState } from "react";
import { FixServer } from "./server";

type Bot = { name: string; invite: string; guild?: string; channel?: string; people: boolean; ask: boolean; log?: boolean; active?: boolean; psa?: string; invites: string; blocked: number; banned: { id: number; reason: string; at: number; by?: string }[]; pending: { id: number; text: string }[] };
type State = { ok: boolean; error?: string; bot?: Bot | null; where?: { id: string; name: string; channels: { id: string; name: string }[] }[]; trouble?: string };

export function Owner() {
  const [s, set] = useState<State>(), [wrong, setWrong] = useState(""), [busy, setBusy] = useState(""), [token, setToken] = useState(""), [channel, setChannel] = useState(""), [anew, again] = useState(false), [link, setLink] = useState<string>(), [psa, setPsa] = useState<string | null>(null), [banId, setBanId] = useState(""), [banReason, setBanReason] = useState(""), [tellId, setTellId] = useState(""), [tellText, setTellText] = useState("");
  const ask = useCallback(async (body?: object, what = "load") => {
    setBusy(what); setWrong("");
    try {
      const r = await fetch("/api/owner", body ? { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify(body) } : undefined), d = (await r.json()) as State;
      if (!d.ok) throw new Error(d.error);
      set(d);
      return true;
    } catch (e) { setWrong(e instanceof Error ? e.message : "That did not work. Try again."); return false; } finally { setBusy(""); }
  }, []);
  useEffect(() => {
    const key = location.hash.slice(1);
    history.replaceState(null, "", location.pathname);
    ask(key ? { do: "enter", token: key } : undefined);
  }, [ask]);
  const bot = s?.bot, where = s?.where ?? [], all = where.flatMap((g) => g.channels.map((c) => ({ ...c, guild: g.name }))), on = all.find((c) => c.id === bot?.channel);
  useEffect(() => { // while the bot is on its way into a server, look again every few seconds
    if (!bot || all.length || s?.trouble) return;
    const t = setInterval(() => { if (!document.hidden) ask(undefined, "wait"); }, 5000);
    return () => clearInterval(t);
  }, [bot, all.length, s?.trouble, ask]);

  if (!s) return <div className="page"><h1>Your website</h1><p role="status" className={wrong ? "wrong" : ""}>{wrong || "Loading"}</p></div>;
  const connect = async (e: React.FormEvent) => { e.preventDefault(); if (await ask({ do: "connect", token }, "connect")) { setToken(""); again(false); } };
  const step = !bot || anew || s.trouble?.includes("token") ? 1 : !all.length ? 2 : !on ? 3 : 4;
  return (
    <div className="page owner">
      <h1>{step === 4 ? "Your bot is on" : "Your Discord bot"}</h1>
      <p>{step === 4 ? <>New builds arrive in <b>#{on!.name}</b> on <b>{on!.guild}</b> with the buttons Allow and Decline. Only what you allow goes on the website.</> : "New builds come to your Discord first, with a picture and two buttons: Allow and Decline. Only what you allow goes on the website."}</p>
      {wrong && <p className="wrong" role="alert">{wrong}</p>}
      {s.trouble && step !== 1 && <p className="wrong" role="alert">{s.trouble}</p>}
      {step < 4 && <ol className="todo">
        <li className={step === 1 ? "now" : "ok"}>
          <h2>Make the bot</h2>
          {step === 1 && <>
            <ol>
              <li>Open <a href="https://discord.com/developers/applications" target="_blank" rel="noreferrer">Discord&apos;s page for bots</a> and sign in.</li>
              <li>Press <b>New Application</b>, call it Skyprint and press <b>Create</b>.</li>
              <li>Open <b>Bot</b> on the left, press <b>Reset Token</b> and copy what it shows.</li>
              <li>Paste it here. It is stored locked and never shown again.</li>
            </ol>
            <form className="row" onSubmit={connect}><input type="password" value={token} onChange={(e) => setToken(e.target.value)} placeholder="Bot token" aria-label="Bot token" autoComplete="off" /><button type="submit" className="main" disabled={!token.trim() || !!busy}>{busy === "connect" ? "Connecting" : "Connect"}</button></form>
          </>}
        </li>
        <li className={step === 2 ? "now" : step > 2 ? "ok" : ""}>
          <h2>Add it to your server</h2>
          {step === 2 && <><p>{bot!.name} is ready. Pick your server on Discord&apos;s page and press Authorize. This page notices it by itself.</p><p><a className="main" href={bot!.invite} target="_blank" rel="noreferrer">Add {bot!.name} to my server</a></p></>}
        </li>
        <li className={step === 3 ? "now" : ""}>
          <h2>Pick the channel</h2>
          {step === 3 && <form className="row" onSubmit={(e) => { e.preventDefault(); ask({ do: "channel", channel: channel || all[0].id }, "channel"); }}>
            <select value={channel || all[0].id} onChange={(e) => setChannel(e.target.value)} aria-label="Channel for new builds">{where.map((g) => <optgroup key={g.id} label={g.name}>{g.channels.map((c) => <option key={c.id} value={c.id}>#{c.name}</option>)}</optgroup>)}</select>
            <button type="submit" className="main" disabled={!!busy}>{busy === "channel" ? "Trying it" : "Use this channel"}</button>
          </form>}
        </li>
      </ol>}
      {step === 4 && <>
        <label className="tick"><input type="checkbox" checked={bot!.people} disabled={!!busy} onChange={(e) => ask({ do: "set", people: e.target.checked }, "set")} />Other people can send builds in from the script and from this website</label>
        <label className="tick"><input type="checkbox" checked={bot!.ask} disabled={!!busy} onChange={(e) => ask({ do: "set", ask: e.target.checked }, "set")} />Ask me about my own library too, before it goes on the website</label>
        {bot!.log !== undefined && <label className="tick"><input type="checkbox" checked={bot!.log} disabled={!!busy} onChange={(e) => ask({ do: "set", log: e.target.checked }, "set")} />Show in the script-log channel who starts the script, with their Roblox name, executor and the server to join</label>}
        {bot!.log && <p className="note">The <b>#on-now</b> channel keeps a live list of who is running the script right now. {bot!.active ? "It is set up." : "Run “Fix my server” below to add it."}</p>}
        {bot!.log && <form className="row" onSubmit={(e) => { e.preventDefault(); ask({ do: "psa", psa: psa === null ? (bot!.psa ?? "") : psa }, "psa").then((ok) => ok && setPsa(null)); }}>
          <input value={psa === null ? (bot!.psa ?? "") : psa} onChange={(e) => setPsa(e.target.value)} maxLength={300} placeholder="A short message everyone running the script sees once (a PSA)" aria-label="PSA for everyone running the script" />
          <button type="submit" className="line" disabled={!!busy}>{busy === "psa" ? "Sending" : (bot!.psa ? "Change it" : "Show this")}</button>
          {bot!.psa && <button type="button" className="line" disabled={!!busy} onClick={() => ask({ do: "psa", psa: "" }, "psa").then((ok) => ok && setPsa(null))}>Clear</button>}
        </form>}
        {bot!.log && <div className="runmod">
          <p className="note">From a line in <b>#script-log</b> you can press <b>Message</b> or <b>Ban</b>. You can also do it here by Roblox ID. A message shows once in their window (text only). A ban stops Skyprint running for them and shows your reason.</p>
          <form className="row" onSubmit={(e) => { e.preventDefault(); const id = Number(tellId); if (!id) return; ask({ do: "tell", id, text: tellText }, "tell").then((ok) => { if (ok) { setTellId(""); setTellText(""); } }); }}>
            <input value={tellId} onChange={(e) => setTellId(e.target.value.replace(/\D/g, ""))} inputMode="numeric" placeholder="Roblox ID" aria-label="Roblox ID to message" />
            <input value={tellText} onChange={(e) => setTellText(e.target.value)} maxLength={300} placeholder="A message they see once" aria-label="Message to that player" />
            <button type="submit" className="line" disabled={!!busy || !tellId || !tellText.trim()}>{busy === "tell" ? "Sending" : "Message"}</button>
          </form>
          <form className="row" onSubmit={(e) => { e.preventDefault(); const id = Number(banId); if (!id) return; ask({ do: "ban", id, reason: banReason }, "ban").then((ok) => { if (ok) { setBanId(""); setBanReason(""); } }); }}>
            <input value={banId} onChange={(e) => setBanId(e.target.value.replace(/\D/g, ""))} inputMode="numeric" placeholder="Roblox ID" aria-label="Roblox ID to ban" />
            <input value={banReason} onChange={(e) => setBanReason(e.target.value)} maxLength={300} placeholder="Why — they see this, Skyprint won't run for them" aria-label="Reason for the ban" />
            <button type="submit" className="line" disabled={!!busy || !banId || !banReason.trim()}>{busy === "ban" ? "Saving" : "Ban"}</button>
          </form>
          {bot!.banned.length > 0 && <ul className="banned">{bot!.banned.map((b) => <li key={b.id}><b>{b.id}</b> — {b.reason} <button type="button" className="line" disabled={!!busy} onClick={() => ask({ do: "unban", id: b.id }, "unban")}>Unban</button></li>)}</ul>}
        </div>}
        <form className="row" onSubmit={(e) => { e.preventDefault(); ask({ do: "channel", channel }, "channel"); }}>
          <select value={channel || bot!.channel} onChange={(e) => setChannel(e.target.value)} aria-label="Channel for new builds">{where.map((g) => <optgroup key={g.id} label={g.name}>{g.channels.map((c) => <option key={c.id} value={c.id}>#{c.name}</option>)}</optgroup>)}</select>
          <button type="submit" className="line" disabled={!!busy || !channel || channel === bot!.channel}>{busy === "channel" ? "Trying it" : "Move there"}</button>
          <button type="button" className="line" onClick={() => again(true)}>New token</button>
        </form>
        <p>In Discord, type <b>/skyprint</b> to rename a build, take one off the website or change these settings.</p>
        <section className="club-link">
          <h3>A Discord button on the website</h3>
          <p>{bot!.invites ? <>It is on, and brings people to <a href={bot!.invites}>{bot!.invites.replace("https://", "")}</a>.</> : "Everybody who opens the website can then join your server. Let the bot make a link, or paste one of yours."}</p>
          <form className="row" onSubmit={async (e) => { e.preventDefault(); if (await ask({ do: "invite", link: link ?? "" }, "invite")) setLink(undefined); }}>
            {!bot!.invites && <button type="button" className="main" disabled={!!busy} onClick={() => ask({ do: "invite" }, "make")}>{busy === "make" ? "Making it" : "Turn it on"}</button>}
            <input type="text" value={link ?? ""} onChange={(e) => setLink(e.target.value)} placeholder="https://discord.gg/" aria-label="Invite link of your server" />
            <button type="submit" className="line" disabled={!!busy || !link?.trim()}>{busy === "invite" ? "Checking it" : "Use my link"}</button>
            {bot!.invites && <button type="button" className="line" disabled={!!busy} onClick={() => ask({ do: "invite", link: "" }, "off")}>Take it off</button>}
          </form>
        </section>
        <FixServer key={bot!.guild} />
      </>}
    </div>
  );
}
