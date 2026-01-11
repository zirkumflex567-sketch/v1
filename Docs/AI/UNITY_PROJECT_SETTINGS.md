# Unity Project Settings Checklist — WMA (Unity 6, URP)

This is a **high-signal** list of project settings that matter for reproducibility and performance.

> Do not change ProjectSettings lightly. Document any changes in the PR/commit.

---

## Editor
- Version Control: **Visible Meta Files**
- Asset Serialization: **Force Text**
- Line endings: consistent (use `.editorconfig`)

## Player (Windows)
- Scripting Backend: IL2CPP (for release builds)
- Api Compatibility: .NET Standard / .NET as required by Unity version
- Incremental GC: ON (keep allocations low anyway)
- Managed Stripping: Medium/High for release, validate reflection usage

## URP / Rendering
- SRP Batcher: ON
- Use Render Graph (Unity 6/URP 17+ default): keep custom render passes minimal
- Shadow distance/resolution: tuned early; avoid “max everything”
- Disable unused features (opaque texture, depth texture) unless required
- Keep shader variant count under control (strip unused keywords if needed)

## Quality
- Define quality tiers (PC High/Med/Low) with explicit targets
- Cap dynamic resolution only if you measure benefit

## Input
- Input System enabled
- Avoid legacy input paths unless necessary

## Localization
- Unity Localization package
- String tables used for DE/EN (see `11_Localization_DE_EN.md`)

