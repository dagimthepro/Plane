import type { Metadata } from "next";
import { Owner } from "../../components/owner";
export const metadata: Metadata = { title: "Your website", robots: { index: false } };
export default function Page() { return <Owner />; }
