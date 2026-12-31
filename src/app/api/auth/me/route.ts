import { NextResponse } from "next/server";
import { getSession } from "@/lib/auth";
import { unauthorized } from "@/lib/validate";

// GET: info user dari session cookie.
export async function GET() {
  const session = await getSession();
  if (!session) return unauthorized();
  return NextResponse.json({ user: session });
}
