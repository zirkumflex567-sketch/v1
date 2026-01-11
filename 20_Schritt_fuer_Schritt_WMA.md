# 20. Schritt-fuer-Schritt Anleitung (WMA bis Release)

Ziel: Von 0 bis Release, in klaren, umsetzbaren Schritten.

---

## 0) Vorbereitung (30–60 Min)
- Lies `Docs/00_README.md` fuer Orientierung.
- Lies `Docs/01_Vision_WMA.md` und `Docs/02_MVP_Scope.md`.
- Lege ein Arbeitslog an (Notizen: Entscheidungen, offene Fragen, Bugs).

---

## 1) Projekt-Setup (Tag 1)
1. Unity 6 Projekt erstellen (URP).
2. Packages installieren: Zenject, Input System, Localization, Cinemachine (optional).
3. Projektstruktur anlegen (Asmdefs, Ordnerstruktur) nach `Docs/03_TechStack_Unity6_URP.md`.
4. Bootstrap-Scene + GameManager/DI Container erstellen (Zenject).
5. Grundscenes anlegen: Bootstrap, MainMenu, Hub, Arena.
6. Git-Repo initialisieren (falls noch nicht).

Check:
- Unity startet ohne Errors.
- Szenen werden korrekt geladen.

Direktlinks:
- Prompt: `Docs/16_Cursor_Codex_Runbooks.md#L11`
- Tech Stack: `Docs/03_TechStack_Unity6_URP.md`

---

## 2) Fahrzeug-Controller + Kamera (Tag 1–2)
1. VehicleController bauen (WASD + Gamepad).
2. VehicleMovement (Rigidbody) + VehicleStats.
3. Third-Person Kamera (Cinemachine optional).
4. Reticle/HUD-Stub.

Check:
- Fahrzeug faehrt sauber, Kamera ruckelt nicht.

Direktlinks:
- Prompt Vehicle: `Docs/16_Cursor_Codex_Runbooks.md#L41`
- Prompt Kamera: `Docs/16_Cursor_Codex_Runbooks.md#L72`

---

## 3) Horde + Combat (Tag 3–5)
1. HordeDirector + WaveManager nach `Docs/07_HordeDirector_Waves.md`.
2. Gegner-Types importieren (Boar, Hyena, Raven).
3. EnemyAI (FSM), DamageReceiver, LootDrop triggern.
4. Weaponsystem (vehicle-mounted) + Projektilpool.
5. HUD: Wellenanzeige + Timer.

Check:
- Gegner spawnen in der Arena, jagen, greifen an.
- Player schiesst, Gegner sterben, Loot droppt.

Direktlinks:
- Prompt Horde: `Docs/16_Cursor_Codex_Runbooks.md#L98`
- Prompt Enemy AI: `Docs/16_Cursor_Codex_Runbooks.md#L130`
- Prompt Combat: `Docs/16_Cursor_Codex_Runbooks.md#L163`
- Prompt Damage: `Docs/16_Cursor_Codex_Runbooks.md#L200`
- Prompt HUD: `Docs/16_Cursor_Codex_Runbooks.md#L232`

---

## 4) Upgrades + Loot (Tag 6–7)
1. LootPickup (Magnet-Radius) bauen.
2. UpgradeData (ScriptableObjects) anlegen.
3. UpgradeSelectionUI (alle 5 Min).
4. UpgradeApplier (Stats/Weapon) integrieren.

Check:
- Loot wird eingesammelt.
- Upgrades greifen sichtbar.

Direktlinks:
- Prompt Loot: `Docs/16_Cursor_Codex_Runbooks.md#L263`
- Prompt Upgrades: `Docs/16_Cursor_Codex_Runbooks.md#L300`

---

## 5) Hub + Save (Tag 8–9)
1. Hub-Scene bauen (UI fuer Shop + Run Summary).
2. Character-Select + Vehicle-Select + Bounty-Select (2 aus 6).
3. SaveSystem (JSON) implementieren.
4. MetaProgress + Shop (Scrap/Tech) anbinden.

Check:
- Auswahl wirkt in Run.
- Save/Load funktioniert.

Direktlinks:
- Prompt Save: `Docs/16_Cursor_Codex_Runbooks.md#L338`
- Prompt Hub/Shop: `Docs/16_Cursor_Codex_Runbooks.md#L375`
- Prompt Summary: `Docs/16_Cursor_Codex_Runbooks.md#L412`

---

## 6) Endboss + Elites (Tag 10)
1. Elite-Varianten implementieren (Stats + Visual).
2. Endboss (3 Varianten) implementieren, telegraphed attacks.
3. Dodge-Fenster testen.

Check:
- Boss erscheint, Angriffe sind dodgebar.

Direktlinks:
- Design-Details: `Docs/06_Enemies_HordeDesign.md`
- Boss-Varianten: `Docs/07_HordeDirector_Waves.md`

---

## 7) UI/UX + Localization (Tag 11)
1. HUD polish (Health/Ammo/Wave/Timer).
2. Pause / Game Over / Extraction Screens.
3. Localization DE/EN integrieren.

Check:
- Alle Texte korrekt, UI lesbar.

Direktlinks:
- Prompt Localization: `Docs/16_Cursor_Codex_Runbooks.md#L486`
- Prompt UI Polish: `Docs/16_Cursor_Codex_Runbooks.md#L522`

---

## 8) Audio + Feedback (Tag 12)
1. SFX (Shots, Hits, Loot, UI).
2. Musikloop + Lautstaerke-Regler.

Check:
- Audio reagiert auf Events.

Direktlinks:
- Prompt Audio: `Docs/16_Cursor_Codex_Runbooks.md#L447`

---

## 9) Coop (optional, Tag 13)
1. 2 Player Setup (Split oder Shared Camera).
2. Shared Loot / Upgrades.
3. Horde Scaling +30%.

Check:
- Zwei Spieler koennen parallel spielen.

Direktlinks:
- Prompt Coop: `Docs/16_Cursor_Codex_Runbooks.md#L558`

---

## 10) QA + Release (Tag 14+)
1. Voller Run bis Extraction/Boss.
2. Performance-Check (FPS stabil).
3. Bugs fixen, kleine Balance-Passes.
4. Build erstellen (PC).
5. Release-Checkliste durchgehen.

Check:
- Build startet, laeuft, speichert, endet sauber.

Direktlinks:
- QA Tasks: `Docs/15_Milestones_Checklists.md`

---

## Quick Troubleshooting
- Spawns zu schwer: Spawnrate senken oder HP Multiplikator reduzieren.
- Framerate drop: Pooling checken, VFX reduzieren, LOD aktivieren.
- Controls komisch: Input Map pruefen, Deadzones setzen.

---

## Siehe auch
- `Docs/15_Milestones_Checklists.md` (Tasks)
- `Docs/16_Cursor_Codex_Runbooks.md` (Prompts)
- `Docs/19_Comparison_Tables.md` (Balancing Tabellen)
