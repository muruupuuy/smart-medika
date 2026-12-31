import { NextResponse } from "next/server";
import { clearSession, getSession } from "@/lib/auth";

// Logout: hapus cookie session dan audit LOGIN logout.
export async function POST() {
  const session = await getSession();
  if (session) {
    const { writeAudit } = await import("@/lib/audit");
    await writeAudit({
      entityType: "users",
      entityId: session.id,
      actor: session,
      action: "LOGOUT",
      keterangan: `logout ${session.username}`,
    });
  }
  await clearSession();
  return NextResponse.json({ ok: true });
}
