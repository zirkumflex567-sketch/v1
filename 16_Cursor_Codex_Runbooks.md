# 🎯 16. Cursor + Codex Runbooks (Per Milestone)

**Use:** Open Cursor, copy one prompt, paste into Codex with project context.
**Rule:** Each prompt is under 800 letters.

---

## 🚀 MILESTONE 1: Setup & Prototype

### **M1.1 Prompt: Project Setup & DI Container**

```
You are a Unity 6 URP developer. Set up core project structure for a horde arena game.
Task: folders + asmdefs (Core, Systems, Entities, UI, Utilities), Zenject container, Bootstrap scene, scene list (Bootstrap, MainMenu, Hub, Arena). Use async scene loading. No assets.
Deliverables: folder tree, .asmdef names, Bootstrap.cs, CoreInstaller + SystemsInstaller templates.
Output C# with namespaces and comments.
```

---

### **M1.2 Prompt: Vehicle Controller & Input**

```
Build a vehicle controller for a top-down horde game.
Specs: WASD + Gamepad, Rigidbody velocity movement, max speed 20, accel 100, coop-ready multiple instances.
Architecture: VehicleController (input), VehicleMovement (physics), IVehicleMovement, VehicleStats.
Deliverables: scripts + Zenject bindings.
Output C# only.
```

---

### **M1.3 Prompt: Camera Controller (Third-Person)**

```
Create a 3rd-person camera for a vehicle.
Specs: follow offset (8m back, 3m up), smooth lerp, no jitter, optional Cinemachine. Support coop (two cameras or shared).
Deliverables: CameraController + optional Cinemachine setup notes.
Output C# only.
```

---

## ⚔️ MILESTONE 2: Horde & Combat

### **M2.1 Prompt: Horde Director & Wave System**

```
Implement a Horde Director with wave progression.
Specs: WaveData SO, spawn budget, difficulty scaling, random spawn in arena volume. Include goldgoblin rare spawns (1/300).
Deliverables: WaveManager, HordeDirector, example WaveData fields.
Output C# only.
```

---

### **M2.2 Prompt: Enemy AI State Machine**

```
Implement simple enemy AI FSM.
States: Idle, Chase, Melee, Ranged, Retreat, Dead. Use detection range, attack cooldowns, crowd avoidance.
Deliverables: EnemyAI.cs + state enum.
Output C# only.
```

---

### **M2.3 Prompt: Combat System & Projectiles**

```
Create vehicle-mounted weapon firing system.
Specs: WeaponData SO, projectile pooling, hitscan option, fire rate, ammo regen, status proc chance.
Deliverables: WeaponController, Projectile, pool usage, WeaponData fields.
Output C# only.
```

---

### **M2.4 Prompt: Enemy Damage Receiver & Death**

```
Implement enemy damage receiver and death flow.
Specs: TakeDamage(int), spawn loot, play VFX/SFX, return to pool, raise OnEnemyKilled event.
Deliverables: EnemyDamageReceiver + event interface.
Output C# only.
```

---

### **M2.5 Prompt: HUD & Wave Display**

```
Build HUD elements for wave and timer.
Specs: Wave text (Wave X / Y), timer mm:ss, bind to WaveManager.
Deliverables: HUD script + minimal UI setup notes.
Output C# only.
```

---

## 💰 MILESTONE 3: Loot & Upgrades

### **M3.1 Prompt: Loot Drop & Pickup System**

```
Create loot drop and pickup with magnet.
Specs: LootDropper on enemy death, LootPickup with radius and lerp to player, pooled objects.
Deliverables: LootDropper, LootPickup, LootType enum.
Output C# only.
```

---

### **M3.2 Prompt: Upgrade Selection & Application**

```
Create run-upgrade system.
Specs: UpgradeData SO, show 3 random choices every 5 min or wave end, apply stat modifiers to vehicle/weapons.
Deliverables: RunUpgradeManager, UpgradeSelectionUI, UpgradeApplier.
Output C# only.
```

---

## 🏪 MILESTONE 4: Hub & Save

### **M4.1 Prompt: Save System (JSON Serialization)**

```
Implement JSON save/load.
Specs: SaveGame root with meta progress + last run, versioning, error handling, create default save.
Deliverables: SaveSystem + data classes.
Output C# only.
```

---

### **M4.2 Prompt: Hub Scene & Shop System**

```
Design Hub UI flow.
Specs: show total Scrap/Tech, shop cards, buy button, update meta progress. Include character select, vehicle select, bounty select (2 of 6).
Deliverables: HubUI controller + shop purchase logic.
Output C# only.
```

---

### **M4.3 Prompt: Run Summary Screen**

```
Create run summary UI.
Specs: time survived, kills, scrap/tech earned, wave reached, extracted yes/no.
Deliverables: RunSummaryUI + data binding.
Output C# only.
```

---

## 🔊 MILESTONE 5: Audio & Polish

### **M5.1 Prompt: Audio System (SFX + Music)**

```
Implement audio system.
Specs: pooled SFX, music loop, volume sliders (master/sfx/music).
Deliverables: AudioManager, SFXPlayer, MusicManager.
Output C# only.
```

---

### **M5.2 Prompt: Localization (DE + EN)**

```
Set up Unity Localization.
Specs: string tables, language selector, refresh UI on change, fallback to EN.
Deliverables: LocalizationManager + setup notes.
Output C# only.
```

---

### **M5.3 Prompt: UI Polish & Game Over Screen**

```
Implement Game Over and Extraction screens.
Specs: show stats, buttons (Restart, Return to Hub), pause menu.
Deliverables: UI controllers + simple flow.
Output C# only.
```

---

## 🤝 MILESTONE 6: Local Coop

### **M6.1 Prompt: 2-Player Setup & Input Handling**

```
Implement local 2-player setup.
Specs: two vehicles, split or shared camera, separate inputs, shared resources/upgrades, horde scaling +30%.
Deliverables: CoopManager + input bindings.
Output C# only.
```

---

**Next:** Extend with M7 prompts if needed.
