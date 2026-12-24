import type { Metadata } from "next";
import { LookAt } from "../../../components/look-at";
export const metadata: Metadata = { title: "Look at a build", robots: { index: false } };
export default async function Look({ params }: { params: Promise<{ at: string }> }) { return <LookAt at={(await params).at} />; }
