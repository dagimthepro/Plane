import { checkOwner, Refused, unpublish } from "../../../../lib/site";

export async function DELETE(request: Request, { params }: { params: Promise<{ id: string }> }) {
  const id = (await params).id.toUpperCase();
  try {
    checkOwner(request.headers.get("x-skyprint-key"));
    return Response.json({ ok: true, gone: await unpublish(id) });
  } catch (e) {
    if (e instanceof Refused) return Response.json({ ok: false, error: e.message }, { status: e.status });
    console.error("taking off failed", e);
    return Response.json({ ok: false, error: "The website could not take it off. Try again." }, { status: 500 });
  }
}
