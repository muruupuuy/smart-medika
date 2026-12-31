import { query } from "@/lib/db";
import type { SessionUser } from "@/lib/auth";

export type AuditAction = "CREATE" | "UPDATE" | "DELETE" | "LOGIN" | "LOGOUT";

export async function writeAudit(params: {
  entityType: string;
  entityId?: string | null;
  actor?: SessionUser | null;
  action: AuditAction;
  keterangan?: string;
  sebelum?: unknown;
  sesudah?: unknown;
}): Promise<void> {
  try {
    await query(
      `INSERT INTO audit_logs (entity_type, entity_id, actor, action, keterangan, payload_sebelum, payload_sesudah)
       VALUES ($1, $2, $3, $4, $5, $6, $7)`,
      [
        params.entityType,
        params.entityId ?? null,
        params.actor?.id ?? null,
        params.action,
        params.keterangan ?? null,
        params.sebelum ? JSON.stringify(params.sebelum) : null,
        params.sesudah ? JSON.stringify(params.sesudah) : null,
      ]
    );
  } catch (err) {
    // Audit tidak boleh memblokir operasi utama; cukup log ke console.
    console.error("[audit] gagal menulis audit log:", err);
  }
}
