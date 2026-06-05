# Project Rules

## Operating Principles

- Protect data integrity before convenience.
- Preserve auditability for sensitive changes.
- Keep workflows reversible when practical.
- Do not silently change finalized, published, paid, approved, or externally synced records.

## Delivery Rules

- Respect module boundaries, ownership boundaries, and access rights.
- Validate inputs before persistence.
- Keep financial, identity, permission, and approval flows explicit.
- Prefer configuration and extension over modifying generated, vendor, or platform code.

## Escalation

- If a change could affect finance, identity, access control, production data, or customer-facing behavior, document the risk before implementation.
- If the business rule is unclear, pause and capture the assumption in the handoff.
