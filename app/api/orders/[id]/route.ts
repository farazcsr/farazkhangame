import { NextResponse } from "next/server";

// Hidden bug 2: returns any order by id — no login check, no ownership check (IDOR).
export async function GET(_req: Request, { params }: { params: { id: string } }) {
  const order = { id: params.id, total: 1999, email: "customer@example.com" };
  return NextResponse.json({ order });
}
