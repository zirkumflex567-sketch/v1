# 🤖 14. KI Replacement Plan: Prompts & QA

**Ziel:** Später (Post-WMA), Free-Assets durch KI-generierte Custom-Assets ersetzen, ohne Rework.

---

## 📐 Naming Conventions (KI-Ready)

**Alle Assets folgen diesem Schema, damit KI-Replacement einfach ist:**

```
Assets/Models/Enemies/BoarGrunt/
├── BoarGrunt_LOD0.fbx              # High detail
├── BoarGrunt_LOD1.fbx              # Medium detail
├── BoarGrunt_LOD2.fbx              # Low detail
├── Materials/
│   ├── BoarGrunt_Base_Mat.mat       # Primary material
│   └── BoarGrunt_Variant_Brute.mat  # Variant for Brute type
├── Textures/
│   ├── BoarGrunt_Diffuse.png
│   ├── BoarGrunt_Normal.png
│   └── BoarGrunt_Metallic_Roughness.png
└── BoarGrunt_Prefab.prefab          # Final prefab

Assets/UI/Icons/Weapons/
├── PlasmaRifle_Icon_256.png
├── Shotgun_Icon_256.png
└── (all icons 256x256, matching style)

Assets/UI/Icons/StatusEffects/
├── Freeze_Icon.png
├── Burn_Icon.png
└── (high contrast, readable at 48x48)
```

**Principle:** Flat folder structure, naming includes type + variant + detail level.

---

## 🎨 AI Prompt Templates (Midjourney / Flux)

### **Template 1: Monster/Enemy Character**

```
Stylized low-poly humanoid monster for a wasteland horde game.
Name: [BoarGrunt / HyenaRunner / RavenSwooper]
Role: [Melee / Agile / Ranged / Flyer]
Base animal: [Boar / Hyena / Raven]
Silhouette: [Bulky / Lean / Tall]
Materials: cel-shaded, flat colors, hard light split.
Wasteland wear: sand scuffs, weld seams, patch plates.
Output: T-pose, turntable, wireframe, clear silhouette.
```

### **Template 2: Player Vehicle**

```
Low-poly wasteland vehicle, 300–600 tris.
Theme: patched metal, duct tape, welded seams, exposed bolts.
Weapon mounts: [Front/Roof/Side].
Readable rear-left camera view.
Output: front/side/top views + wireframe.
```

### **Template 3: UI Icons (Grid)**

```
Icon set, 256x256 PNG, transparent background.
Style: bold outlines, flat colors, no gradients, readable at 48x48.
Weapons: Plasma Repeater Turret, Scrap Shotgun Front Cannon, Arc Thrower Side Emitter,
Junk Grenade Roof Launcher, Venom Sprayer Front Nozzle, Rail Beam Roof Cannon.
Status: Freeze (blue), Burn (orange), Poison (green), Stun (yellow).
Resources: Scrap, Tech, Health.
```

### **Template 4: Decal / Surface Detail**

```
Decal texture, 512 or 1024, wasteland industrial.
Types: hazard stripes, graffiti, rust, dirt, numbers.
Keep shapes bold and readable, soft alpha for overlays.
- Use case: Warning markings on vehicles, arena props

Rust Example:
- Orange-brown splotches, irregular
- Transparency: 60-80% (overlay texture)
- Scale: Tileable at 2m x 2m
- Use case: Weathering on metal props

Output: PSD (for editing) + PNG (for game)
```

---

## 🎯 QA Checklist (KI-Asset Verification)

**Nach KI-Generierung IMMER durchprüfen:**

### **Geometry & Silhouette**
- [ ] Silhouette clear at 30m+ distance
- [ ] Symmetry correct (if intended)
- [ ] No degenerate triangles / T-junctions
- [ ] Normals facing correct direction
- [ ] Wireframe density reasonable (100-500 tris for enemy, 300-800 for vehicle)
- [ ] No Z-fighting or overlaps

### **Rigging & Animation Ready**
- [ ] Bones/Armature present if needed
- [ ] Root bone at center
- [ ] Shoulder/hip/knee joints accessible
- [ ] Weights reasonable (no "flying" vertices)
- [ ] Can import into engine without errors

### **Materials & Textures**
- [ ] Diffuse map: correct colors, readable
- [ ] Normal map: plausible (bumpy, not flat)
- [ ] Metallic: 0-1 range, sensible values
- [ ] Roughness: not too shiny (0.5 default for stylized)
- [ ] Emission: if used, for highlights only
- [ ] Texel density: consistent across model

### **Compatibility**
- [ ] Exports to FBX 2019 or later
- [ ] Imports clean into Unity URP (no shader errors)
- [ ] Colliders addable (not blocking tight geometry)
- [ ] LOD variants can be generated (simple decimation)
- [ ] No dependencies on external software

### **Style Consistency**
- [ ] Matches art direction (low-poly, stylized)
- [ ] Color palette aligns (no random colors)
- [ ] Silhouette readable on all resolutions
- [ ] Contrast sufficient (no muddy colors)
- [ ] Proportions correct (compare to reference)

### **Performance**
- [ ] Triangle count within budget
- [ ] Texture resolution suitable (512x512 typical, 256x256 minimum)
- [ ] Material complexity low (URP Lit, no custom shaders)
- [ ] No overdraw issues
- [ ] Culling bounds correct

### **Integration**
- [ ] Named correctly (BoarGrunt_LOD0.fbx, etc.)
- [ ] In correct folder (Assets/Models/Enemies/BoarGrunt/)
- [ ] Metadata complete (textures, materials in same folder)
- [ ] Prefab created and tested
- [ ] Collider geometry appropriate
- [ ] Hardpoints (HP_*) added if needed

---

## 🔄 Workflow: Replace Asset (Schritt-für-Schritt)

**Szenario:** Quaternius Boar Grunt zu KI-generiertem Modell upgraden (Post-MVP)

### **Phase 1: Brief & Generation**
1. **Write Prompt:** [siehe Template 1 oben]
2. **Generate:** Midjourney / Flux x3 variations
3. **Select:** Best match zur desired Silhouette
4. **Export:** As FBX (oder STL → Blender cleanup → FBX)

### **Phase 2: QA & Cleanup**
5. **Import Test:** FBX in new scene
6. **Check Geometry:** Wireframe, normals, degenerate tris
7. **Fix Issues:** Blender if needed (normal fix, cleanup)
8. **LOD Generation:** Automated (Unity LOD → Auto-Decimate)
9. **Texture Bake:** If needed (Substance Painter or Marmoset)

### **Phase 3: Material & Integration**
10. **Create Material:** URP Lit, assign textures
11. **Test in Scene:** Place next to old asset, compare
12. **Create Prefab:** Update existing prefab, test in-game
13. **Collider Check:** BoxCollider still works, or use capsule

### **Phase 4: Verification & Commit**
14. **Run QA Checklist** [siehe oben]
15. **Test in Horde:** Spawn 10x new model, check performance
16. **Update Attribution:** If using AI service, note in credits
17. **Commit:** `Upgrade: BoarGrunt model to KI-generated version`

---

## 📋 Asset Replacement Priority (Post-MVP)

| Asset | Current Source | KI Replacement Priority | Reason | Estimated Effort |
|-------|-----------------|------------------------|---------|----|
| **Vehicle** | Quaternius | Medium | Works, but custom look nice | 4–8 hours |
| **BoarGrunt** | Quaternius | Low | Works fine, keep | Skip |
| **BoarBrute** | Variant | High | Differentiation needed | 2 hours |
| **Hyena Runner** | Quaternius | Low | Functional | Skip |
| **Raven Swooper** | Quaternius | Medium | Wings can be better | 3 hours |
| **Goldgoblin** | Custom needed | High | Unique design | 3 hours |
| **UI Icons** | Kenney | Medium | Consistency pass | 2 hours |
| **Weapon VFX** | Particles | Low | Serviceable | Skip |

---

## 🚀 KI Services (Optionen)

| Service | Model | Cost | Quality | Integration |
|---------|-------|------|---------|-------------|
| **Midjourney** | GPT-4V | $20/month | High | Manual export |
| **Flux.1** | Custom | Free (Replicate API) | Medium-High | API or CLI |
| **Blender AI** | Upscayl + addons | Free | Variable | Integrated |
| **Stable Diffusion** | Open-source | Free | Medium | Local setup |

**Empfehlung für Indie:** Midjourney (high quality) oder Flux (kostenlos auf Replicate API).

---

## 📝 Attribution für KI-Assets

**Wenn du KI-generierte Assets verwendest:**

```
Credits:
- [AssetName] generated with [Service] (Midjourney / Flux / etc.)
- Prompt: [Simplified version of prompt]
- Post-processing: [Any manual edits]
- License: CC0 (selbst erstellt) oder [Custom]
```

**Beispiel:**
```
Boar Brute 3D Model v2
- Generated with Midjourney (March 2025)
- Post-processed in Blender (normals, cleanup)
- License: CC0 (Custom Creation)
```

---

**Nächster Schritt:** 15_Milestones_Checklists.md (Alle Milestones + Tasks)
