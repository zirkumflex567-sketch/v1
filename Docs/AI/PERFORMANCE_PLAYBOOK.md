# Performance Playbook (Unity 6 + URP) — WMA

This document is **agent-focused**: it contains the decisions and checklists that keep WMA fast in horde scenarios.

> Rule 0: **Profile first**, optimize second. Regressions are prevented by habits and guardrails.

---

## 1) Performance targets (MVP)

Primary target:
- Windows PC, 1440p @ 60 FPS (16.67 ms budget)

Secondary (later):
- Mobile 30 FPS (33.33 ms budget)

Horde scenes must remain stable: avoid spikes, avoid GC, avoid shader variant blowups.

---

## 2) Profiling workflow (repeatable)

### A) Establish a reproducible scenario
- Use a fixed seed (or deterministic wave script).
- Spawn a known number of enemies (e.g., 50 / 150 / 300) in a test arena.
- Record: average frame, 1% low, max spikes.

### B) Tools to use (order)
1. Unity Profiler (CPU + GPU modules)
2. Frame Debugger (draw call + overdraw sanity)
3. RenderDoc (only if GPU issue is unclear)
4. Memory Profiler (leaks, texture/memory pressure)

### C) What you record
- CPU: main thread time, scripts, physics, animation, rendering
- GC: allocations per frame (should be ~0 in combat)
- GPU: overdraw hotspots, shadow cost, transparent cost
- Batches/draw calls: trends, not absolute numbers

---

## 3) CPU doctrine (what actually moves the needle)

### Enemy update cost
- Avoid per-enemy Update when possible:
  - a system-level tick over arrays is cheaper than many MonoBehaviour Updates
- Avoid per-enemy physics queries:
  - batch queries, or use a spatial grid
- Avoid per-enemy string ops and logs

### Garbage collector
- “0 alloc in combat” is a hard requirement.
- Common alloc sources:
  - LINQ / foreach enumerators
  - closures / lambdas
  - `string.Format` / interpolation
  - boxing via `object` or non-generic collections

---

## 4) Physics doctrine

- Prefer primitive colliders.
- Use `Physics.*NonAlloc` for repeated overlap/casts.
- Reuse arrays and lists; cap results.
- Reduce collision matrix complexity:
  - fewer layers interacting is cheaper than lots of dynamic collisions.

---

## 5) GPU doctrine (URP)

### High-impact cost drivers
- Shadows (distance + cascades + many shadow casters)
- Transparency / particles (overdraw)
- Too many unique materials (state changes)
- Too many real-time lights

### “Good defaults”
- Use SRP Batcher; keep shaders SRP-batcher compatible.
- Prefer GPU instancing for repeated props/enemies if material + shader allow it.
- Cap shadow distance and shadow resolution early, then measure.

### Unity 6 / URP 17+ note
URP 17 introduces the render graph system; custom render passes may require rewriting to the render graph API.
Keep custom passes to an absolute minimum in MVP.

---

## 6) Content budgets (starting point, adjust with profiling)

Enemies (per instance):
- 1 material ideally
- LODs strongly recommended
- avoid expensive skinning + complex shaders

VFX:
- avoid full-screen alpha storms
- pool effects
- reduce particle lifetime and count

Textures:
- keep memory pressure low; avoid large uncompressed textures
- make sure mipmaps are enabled for world textures

---

## 7) PR checklist (agent must pass)

Before finishing:
- No new per-frame allocations in combat loops
- Pools used for repeated spawns
- No new shader keyword explosion
- A smoke scenario was tested (PlayMode test or manual)

Prototype exception
- If a shortcut is needed to ship a playable prototype, keep it out of hot paths,
  add a TODO, and track it for the polish milestone.
