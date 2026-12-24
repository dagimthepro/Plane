import Link from "next/link";
export default function NotFound() { return <div className="none"><h1>That build is not here</h1><p>It may have been taken off the site.</p><Link className="line" href="/">Show all builds</Link></div>; }
