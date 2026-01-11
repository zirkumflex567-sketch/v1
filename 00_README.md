# WMA README

Project: WMA (working title)
Type: Top-down 3D multiplayer PvPvE vehicle arena
Teams: 2v2 (4 players total)
Vehicles: single-seat only
Core loop: waves + loot + upgrades + extraction

This repo is documentation-first. The current goal is a trimmed MVA to reach a playable build fast.

Docs quick map
- 01_Vision_WMA.md: vision, pillars, match flow
- 02_MVP_Scope.md: MVA scope and out-of-scope
- 03_TechStack_Unity6_URP.md: packages and setup
- 04_Architecture_Modular.md: systems and boundaries
- 05_DataModel_ScriptableObjects.md: data model
- 06_Enemies_HordeDesign.md: enemy roster
- 07_HordeDirector_Waves.md: wave system
- 08_Weapons_StatusEffects.md: weapons and status
- 09_UI_UX.md: screens and HUD
- 10_Save_Meta.md: save and progression
- 11_Localization_DE_EN.md: localization glossary
- 12_AssetStack_FreeFirst.md: asset candidates (verify licenses)
- 13_Licenses_Attribution.md: license table
- 14_KI_ReplacementPlan.md: AI asset prompts
- 15_Milestones_Checklists.md: plan and checklists
- 16_Cursor_Codex_Runbooks.md: prompts and runbooks
- 18_Characters_WMA.md: driver personas
- 19_Comparison_Tables.md: balance tables
- 20_Schritt_fuer_Schritt_WMA.md: step-by-step guide
- 21_AI_Checklist_WMA.md: AI setup checklist
- 22_Audio_Suno_Prompts.md: audio generation prompts

Core constraints
- Top-down 3D camera, readable at 1440p
- PvPvE with waves and extraction
- 2-player teams (2v2), single-seat vehicles
- Many different weapons (large catalog, consistent balance)
- No handheld weapons
- Cel-shaded visual style (consistent across assets)
- Multiplayer stack: UGS Netcode for Entities + Entities Graphics + Multiplayer Services

Note on assets
A user-provided list of free Unity Asset Store packages is tracked in 12_AssetStack_FreeFirst.md.
Treat it as a candidate list only. Verify licenses and compatibility before use.
