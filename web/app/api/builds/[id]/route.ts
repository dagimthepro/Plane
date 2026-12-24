import { revalidatePath } from "next/cache";
import { checkOwner, Refused, unpublish } from "../../../../lib/site";

export async function DELETE(request: Request, { params }: { params: Promise<{ id: string }> }) {
  const id = (await params).id.toUpperCase();
  try {
    await checkOwner(request.headers.get("x-skyprint-key"), false);
    const gone = await unpublish(id);
    if (gone) { revalidatePath("/"); revalidatePath(`/b/${id}`); }
    return Response.json({ ok: true, gone });
  } catch (e) {
    if (e instanceof Refused) return Response.json({ ok: false, error: e.message }, { status: e.status });
    console.error("taking off failed", e);
    return Response.json({ ok: false, error: "The website could not take it off. Try again." }, { status: 500 });
  }
}
