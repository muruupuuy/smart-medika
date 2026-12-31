import { NextResponse } from "next/server";
import { queryOne } from "@/lib/db";
import { setSession, verifyPassword, type SessionUser } from "@/lib/auth";
import { badRequest, unauthorized } from "@/lib/validate";
import { writeAudit } from "@/lib/audit";

type LoginBody = { username?: string; password?: string };

export async function POST(request: Request) {
  let body: LoginBody;
  try {
    body = (await request.json()) as LoginBody;
  } catch {
    return badRequest("Format JSON tidak valid");
  }
  const username = body?.username?.trim();
  const password = body?.password;
  if (!username || !password || typeof password !== "string") {
    return badRequest("Username dan password wajib diisi");
  }

  const user = await queryOne<{
    id: string;
    username: string;
    nama_lengkap: string;
    role: string;
    password_hash: string;
    status: string;
  }>("SELECT id, username, nama_lengkap, role, password_hash, status FROM users WHERE username = $1", [username]);

  if (!user || !verifyPassword(password, user.password_hash)) {
    return unauthorized("Username atau password salah");
  }
  if (user.status !== "active") {
    return unauthorized("Akun dinonaktifkan. Hubungi administrator.");
  }

  const sessionUser: SessionUser = {
    id: user.id,
    username: user.username,
    nama_lengkap: user.nama_lengkap,
    role: user.role as SessionUser["role"],
  };
  await setSession(sessionUser);
  await writeAudit({
    entityType: "users",
    entityId: user.id,
    actor: sessionUser,
    action: "LOGIN",
    keterangan: `login ${user.username}`,
  });

  return NextResponse.json({ ok: true, user: sessionUser });
}
