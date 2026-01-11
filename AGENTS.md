# AGENTS.md - WMA (Unity 6 + URP) operating manual

This repo is a Unity 6 URP game project (WMA: cel-shaded wasteland horde arena).
AGENTS.md is the machine-first source of truth for safe, fast, reproducible work.

Precedence rules
- The closest AGENTS.md to the file you edit wins (nested AGENTS.md override this one).
- Explicit user instructions override everything here.
- If a rule must be violated to satisfy the user, call it out and explain the risk.

References (repo-local)
- 02_MVP_Scope.md - MVP definition of done + scope
- 03_TechStack_Unity6_URP.md - tech stack + packages + baseline settings
- 04_Architecture_Modular.md - modular architecture + system patterns
- 10_Save_Meta.md - save + meta progression
- 13_Licenses_Attribution.md - license ledger + attribution workflow
- 16_Cursor_Codex_Runbooks.md - copy/paste runbooks for milestones
- 21_AI_Checklist_WMA.md - master checklist (single source of truth)
- 22_Audio_Suno_Prompts.md - Suno prompts for SFX and loops
- setup/setup_windows.ps1 - automated setup script
- setup/links_downloads.md - canonical links list
- Docs/AI/* - performance, content pipeline, CI, MCP ops, project settings

1) Prime Directive (non-negotiable)
- Keep the project compilable and (when feasible) playable after every task.
- Prefer small, reviewable diffs; avoid drive-by refactors.
- Treat frame-time stability as a feature (avoid spikes, avoid GC churn).
- Use data-driven design: ScriptableObject configs + runtime state separation.
- Pool anything that spawns repeatedly (enemies, projectiles, VFX, pickups, UI popups).
- Enforce license hygiene: every new asset/dependency must be attributable and compatible.
- Prototype-first: prioritize a playable prototype over perfection. If a shortcut is needed,
  isolate it, add a TODO, and avoid placing it in hot paths.

Must not
- Introduce heavy dependencies (DOTS/Entities, Netcode, big runtime frameworks) unless requested or clearly justified.
  Addressables are allowed if asset management becomes painful.
- Add per-frame allocations (LINQ, new in Update/FixedUpdate, boxing, hidden alloc APIs) in hot paths.
- Use FindObjectOfType/GameObject.Find/reflection/Resources.Load in gameplay loops.
  One-time bootstrap/editor tooling is acceptable.
- Log per-frame or per-entity in combat scenes (gate and rate-limit logs).

2) Repo and MVP constraints
- Vehicle-mounted weapons only (no handheld weapons).
- MVP includes: core combat + 6 enemy types + loot/upgrades + extraction + hub shop + save/load + meta progression.
- Target (MVP): Windows PC 1440p @ 60 FPS. Later: mobile 30 FPS.

3) Setup and daily commands
Baseline toolchain (Windows)
- Unity Hub + Unity 6 LTS (URP template)
- Git + Git LFS
- Blender
- Cursor or VS Code/Rider
- .NET SDKs 6/7/8 + Desktop runtimes 6/7/8
- Node.js LTS + Python 3.11
- openupm-cli, uv/uvx, 7-Zip

Automation
- Use setup/setup_windows.ps1 for installs and downloads.
- Use setup/links_downloads.md for canonical sources.

Unity version and settings
- Use the Unity version pinned in ProjectSettings/ProjectVersion.txt.
- Do not change ProjectSettings unless required; document any changes.

Pragmatism note
- If a best-practice slows down prototyping, use a minimal workaround and document it.
  Revisit in polish phase.

DevSuite (optional)
- DevSuite exists but is not required; do not set it up unless requested.

CI / smoke checks (run when relevant)
- EditMode tests or manual smoke: Boot -> Main Menu -> Hub -> Arena -> survive 30s -> return -> quit.
- Unity batchmode examples are in Docs/AI/CI_TESTING.md.

4) Architecture rules (how to structure code)
- Use asmdefs to enforce boundaries and reduce compile time.
- Default layering: Core, Systems, Entities, UI, Utilities.
- Avoid circular references; extract interfaces to Core.
- ScriptableObjects are immutable config; runtime state lives in runtime data.
- Prefer explicit interfaces or lightweight event channels; avoid mega-buses.

5) Performance doctrine (Unity 6 + URP)
- Measure first (Profiler). No GC allocations in combat loops.
- Use Physics.*NonAlloc for frequent queries; cache arrays.
- Mandatory pooling for enemies, projectiles, loot, impact VFX, floating text.
- URP: keep materials/shader variants minimal, SRP Batcher on, limit transparency/overdraw.
- See Docs/AI/PERFORMANCE_PLAYBOOK.md.

6) Asset pipeline (minimum rules)
- 1 Unity unit = 1 meter (consistent scale).
- Prefer simple colliders; mesh colliders only if static and required.
- Disable Read/Write unless needed.
- LODs for enemies and large props.
- Naming rules in Docs/AI/CONTENT_PIPELINE.md and Assets/Art/AGENTS.md.

7) Audio policy
- Primary SFX source: Suno AI (see 22_Audio_Suno_Prompts.md).
- Keep SFX short and dry; use Audio Mixer for mix control.
- Track licensing/attribution in 13_Licenses_Attribution.md.

8) Version control (Git + LFS + merges)
- Binary assets must be in LFS (fbx, blend, psd, large png, wav/ogg).
- Unity YAML merge configured via Tools/git/setup-unityyamlmerge.*.

9) Security and safety
- Never commit secrets or tokens.
- Use MCP tools with least privilege; review diffs after tool edits.
- See Docs/AI/SECURITY_AND_LICENSES.md and Docs/AI/MCP_OPERATIONS.md.

10) Definition of done for agent changes
- Project compiles with no new errors.
- No new per-frame allocations in hot paths.
- Gameplay changes validated (PlayMode test or manual smoke).
- Docs updated when behavior or conventions change.

11) Nested AGENTS.md locations
- Assets/Scripts/AGENTS.md - C# hot-path rules and patterns
- Assets/Art/AGENTS.md - import/budget/naming rules for art
- Tools/AGENTS.md - CI tooling and MCP usage
