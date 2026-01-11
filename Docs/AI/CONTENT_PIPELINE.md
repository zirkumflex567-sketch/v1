# Content Pipeline Guide — WMA (URP, cel‑shaded)

This guide defines the **repeatable asset pipeline** that keeps visuals consistent and performance stable.

---

## 1) Folder conventions (recommended)

- `Assets/Art/Characters/`
- `Assets/Art/Enemies/`
- `Assets/Art/Vehicles/`
- `Assets/Art/Environment/`
- `Assets/Art/VFX/`
- `Assets/Art/UI/`
- `Assets/Audio/`

Keep “source” files (e.g., `.blend`, `.psd`) either:
- in a dedicated `Assets/_Source/` (LFS), or
- outside Unity and referenced via export process (team preference)

---

## 2) Naming conventions (required)

- Prefabs: `PF_Thing`
- Materials: `MAT_Thing`
- Textures: `TEX_Thing_[Albedo|Normal|Mask|Emission]`
- Animations: `AN_Thing_Action`
- Audio: `SFX_Thing_Action`, `MUS_Theme_Name`

---

## 3) Models (FBX/GLB)

### Authoring rules
- Units: meters
- Pivot: sensible (feet for characters, center for props)
- Freeze transforms before export
- One UV set minimum; second UV only if needed

### Unity import defaults
- Read/Write: OFF unless required
- Mesh compression: ON (validate visual impact)
- Generate colliders: OFF by default; add colliders intentionally
- Rig: only if skinned/animated

### LODs
- If an asset can appear >20 times on screen, assume it needs LOD.
- Use `LODGroup` and keep LOD transitions smooth.

---

## 4) Textures

### General
- Use mipmaps for world textures
- Keep texture sizes modest; upgrade only with justification
- Prefer channel-packed masks

### UI
- UI textures: no mipmaps unless scaled in-world
- Use sprite atlases where helpful

---

## 5) Materials / toon look (URP)

- Prefer shared master materials and a small set of shader graphs.
- Avoid per-asset shader graph forks.
- Keep shader keywords minimal (variant explosion is a perf and build-time killer).

---

## 6) VFX

- Particles should be readable silhouettes, not “smoke wallpaper”.
- Prefer fewer particles with stronger shapes.
- Pool VFX prefabs; never Instantiate/Destroy repeatedly during combat.
- Keep trails and decals short-lived; cap active instances.

---

## 7) Audio

- Use compressed formats appropriate to platform (OGG/Vorbis commonly).
- Avoid huge uncompressed clips in runtime memory.
- Stream long music tracks when appropriate.

---

## 8) QA before merge

- No missing references in prefabs
- Scale sanity check against 1m cube
- Import settings reviewed (Read/Write OFF, compression ON)
- LODs present where needed
- License entry updated (Docs/13_Licenses_Attribution.md)

