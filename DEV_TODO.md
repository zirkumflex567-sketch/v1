# Horde Arena MVP – Nächste Aufgaben

Kurze Liste offener Schritte nach aktuellem Scaffold-Stand.

## Scenes & Flow
- [ ] Arena-Szene öffnen und HUDCanvas-Prefab platzieren (Health/Ammo/Wave/Timer binden).
- [ ] Bootstrap als erste Scene in Build Settings ganz oben prüfen.
- [ ] _Loading-Szene: einfache Lade-UI oder Placeholder-Text.
- [ ] Hub-Szene: Placeholder-Layout (Spawnpunkt, Shop-Marker) anlegen.

## UI / UX
- [ ] MainMenu: Vehicle-/Character-Select-Buttons als Platzhalter ergänzen (noch ohne Logik).
- [ ] Pause/Menu/GameOver Screens stubs erstellen (Canvas + Buttons, noch ohne Funktion).
- [ ] Localization: String Tables (DE/EN) anlegen, erste Keys für HUD/MainMenu.

## Data / ScriptableObjects
- [ ] Mehr Beispiel-SOs anlegen: zusätzliche Enemies (3–4), Weapons (min. 2), VehicleData für Motorrad/Jeep.
- [ ] WaveSet mit 3+ Waves aus Beispiel-Enemies füllen.
- [ ] BountyData: 6 Beispiel-Kopfgelder (Reward + kurzer Effekt-Text).

## Systems (Stubs weiter ausfüllen, keine komplexe Logik)
- [ ] VehicleController: Input-Hooks (Input System) + einfache Movement-Platzhalter.
- [ ] WeaponController: FirePrimary/Secondary stubs mit TODO-Kommentaren für Pooling/Projectiles.
- [ ] HordeDirector: Wave-Tick-Gerüst (Timer, SpawnPoints Array nutzen, TODO für Spawning).
- [ ] EnemyController: einfache State-Enum + TODO für Chase/Attack.
- [ ] LootSystem: TODO für Spawn/Pickup Event-Hooks.

## Prefabs
- [ ] Placeholder-Fahrzeug mit VehicleController + VehicleData Referenz.
- [ ] Placeholder-Enemy mit EnemyController + EnemyData Referenz.
- [ ] LootPlaceholder mit Pickup-Trigger (Collider isTrigger) + TODO zum Award.
- [ ] UI Prefabs für Pause/GameOver Screens (Canvas + Text/Button).

## Save / Meta
- [ ] Einfaches Save-Interface (JSON/PlayerPrefs) Stub anlegen, RunSaveData nutzen.
- [ ] Hub-Shop-Stub: Script mit TODO für Preise/Käufe.

## Tech/Packages
- [ ] Localization-Package aktiv testen (StringTableAsset anlegen) und in Bootstrap initialisieren.
- [ ] Input System: PlayerInput asset für Vehicle anlegen (Keyboard/Pad) und in VehicleController referenzieren.

## QA / Housekeeping
- [ ] Scenes: sicherstellen, dass EventSystem je Szene vorhanden ist (Arena, Hub).
- [ ] Konsistente Ordnerstruktur für Assets/Prefabs/ScriptableObjects (bereits begonnen) beibehalten.
- [ ] Optional: Editor-Menü "Tools/Create Default SO" nur bei Bedarf ausführen oder danach entfernen.
