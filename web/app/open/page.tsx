import type { Metadata } from "next";
import { OpenCode } from "../../components/open-code";
export const metadata: Metadata = { title: "Open a code", description: "Paste a Skyprint build code and look at the build in 3D before you build it." };
export default function Open() { return <OpenCode />; }
