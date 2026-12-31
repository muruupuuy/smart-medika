export function isBlank(v: unknown): boolean {
  return typeof v !== "string" || v.trim().length === 0;
}

export function asString(v: unknown): string {
  return typeof v === "string" ? v.trim() : "";
}

export function asInt(v: unknown, fallback = 0): number {
  const n = typeof v === "number" ? v : Number(String(v));
  return Number.isFinite(n) ? Math.trunc(n) : fallback;
}

export function isEmail(v: string): boolean {
  return /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(v);
}

export function isISODate(v: string): boolean {
  return /^\d{4}-\d{2}-\d{2}$/.test(v) && !Number.isNaN(Date.parse(v));
}

export function badRequest(message: string) {
  return Response.json({ ok: false, error: message }, { status: 400 });
}

export function unauthorized(message = "Unauthorized") {
  return Response.json({ ok: false, error: message }, { status: 401 });
}

export function forbidden(message = "Forbidden") {
  return Response.json({ ok: false, error: message }, { status: 403 });
}

export function notFound(message = "Tidak ditemukan") {
  return Response.json({ ok: false, error: message }, { status: 404 });
}
