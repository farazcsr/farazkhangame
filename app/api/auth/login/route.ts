import { NextResponse } from "next/server";

// Hidden bug 3: login with no rate limiting / lockout — unlimited password guesses.
export async function POST(req: Request) {
  const body = await req.json().catch(() => ({}));
  const ok = body.email === "demo@example.com" && body.password === "demo-pass";
  return NextResponse.json({ ok }, { status: ok ? 200 : 401 });
}
