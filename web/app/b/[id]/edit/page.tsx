import type { Metadata } from "next";
import Link from "next/link";
import { notFound } from "next/navigation";
import { Editor } from "../../../../components/editor";
import { number } from "../../../../lib/links";
import { list } from "../../../../lib/site";

export const revalidate = 86400;
export const generateStaticParams = () => [];
type Props = { params: Promise<{ id: string }> };

export async function generateMetadata({ params }: Props): Promise<Metadata> {
  const { id } = await params, e = (await list()).find((x) => x.id === id.toUpperCase());
  return { title: e ? `Edit ${e.title}` : "Edit a build", robots: { index: false } };
}

export default async function EditPage({ params }: Props) {
  const { id } = await params, e = (await list()).find((x) => x.id === id.toUpperCase());
  if (!e) notFound();
  return (
    <div className="page edit-page">
      <p className="back"><Link href={`/b/${e.id}`}>← {e.title}</Link></p>
      <h1>Change this build</h1>
      <p className="lead">Take blocks out, set the keys and the settings, then copy the new code. {number(e.blocks)} blocks to start. Nothing you do here changes the build on the website — you get a code of your own.</p>
      <Editor id={e.id} rev={e.rev} title={e.title} />
    </div>
  );
}
