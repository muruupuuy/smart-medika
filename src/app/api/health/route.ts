import { NextResponse } from "next/server";
import { query } from "@/lib/db";

// Health check: cek koneksi DB.
export async function GET() {
  try {
    await query("SELECT 1 AS ok");
    return NextResponse.json({
      ok: true,
      db: "connected",
      time: new Date().toISOString(),
    });
  } catch (err) {
    return NextResponse.json(
      { ok: false, db: "disconnected", error: (err as Error).message },
      { status: 503 }
    );
  }
}
