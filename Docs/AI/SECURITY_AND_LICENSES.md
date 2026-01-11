# Security & Licenses — WMA

This document defines “don’t get sued / don’t leak secrets” guardrails.

---

## 1) Secrets & credentials (never commit)

Never commit:
- API keys, tokens, private URLs
- Unity Services credentials (unless explicitly intended + rotated)
- SSH keys, certificates
- `.env` files with secrets

Use:
- local-only config files ignored by git
- Unity Secrets / environment variables in CI

---

## 2) Dependency hygiene

Before adding a dependency:
- justify why built-in Unity packages aren’t enough
- confirm license compatibility
- prefer small, MIT/BSD/Apache dependencies

Avoid:
- GPL / AGPL in shipped runtime (unless you fully understand the obligations)
- “No Derivatives” (ND) licensed assets for commercial games

---

## 3) Asset attribution workflow (required)

Source-of-truth is `13_Licenses_Attribution.md`.
For every imported asset pack, model, texture, sound, or code:
- record source link
- record license type (CC0, CC-BY, MIT, etc.)
- record required attribution text
- record any restrictions (commercial use, share-alike)

---

## 4) MCP / tool safety

When using MCP servers (filesystem, browser automation):
- grant least privilege (repo folder only)
- require human approval for deletes/moves
- review diffs after tool-driven changes

See `Docs/AI/MCP_OPERATIONS.md`.

