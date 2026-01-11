# 4️⃣ Modular Architecture & Systems Design

**Principle:** Everything is a System. Systems communicate via Events or Interfaces.

---

## 🏗️ System Overview

### **Architecture Layers**

Layers:
- Core: config, bootstrap, shared interfaces
- Systems: wave director, loot, upgrades, save
- Entities: vehicle, enemy, projectile
- Net: authority, replication, session flow
- UI: HUD, lobby, results
- Utilities: pooling, math, timers

### **Key Rules**

- Server authoritative simulation
- Client input is commands only
- Runtime state separated from ScriptableObject config
- Pool all frequently spawned objects

### **Complete System Hierarchy**

```
┌─────────────────────────────────────────────────┐
│              GameManager (Root)                 │
├─────────────────────────────────────────────────┤
│
├─ Bootstrap System (Scene Loading, DI Container)
│
├─ Networking System (Server Authority, Replication)
│  ├─ NetworkManager (UGS Netcode for Entities)
│  ├─ AuthorityManager (Server owns AI, waves, loot, extraction)
│  ├─ ReplicationSystem (State sync to clients)
│  └─ SessionFlow (Lobby -> Arena -> Results)
│
├─ Vehicle System
│  ├─ VehicleController (Input → Movement)
│  ├─ VehicleStats (Health, Armor, Speed)
│  └─ VehicleDamageReceiver
│
├─ Character System (Driver Personas)
│  ├─ DriverSelect (Pre-Match)
│  ├─ DriverStats (Speed, Armor, Cooldown, Loot bonuses)
│  └─ DriverPerks
│
├─ Combat System
│  ├─ WeaponController (Primary + Secondary)
│  ├─ Projectile Manager (Pooling)
│  ├─ HitscanHandler (Raycast + Damage)
│  └─ CombatEvents (OnShot, OnHit, OnKill)
│
├─ Horde Director (Spawning, Waves, Difficulty)
│  ├─ WaveManager (Current Wave Logic)
│  ├─ SpawnerController (Enemy Spawn Volumes)
│  └─ DifficultyScaler (Wave-based tuning, scales with player count)
│
├─ Enemy System
│  ├─ EnemyFactory (Instantiation from SO)
│  ├─ EnemyPool (Object Reuse)
│  ├─ EnemyAI (State Machine per enemy)
│  └─ EnemyDamageReceiver
│
├─ Loot System
│  ├─ LootDropper (Spawn drops on enemy death)
│  ├─ LootPickup (Magnet radius, collection)
│  └─ ResourceAccumulator (Scrap/Tech count)
│
├─ Upgrade System
│  ├─ RunUpgradeManager (Current session upgrades)
│  ├─ UpgradeSelectionUI
│  └─ UpgradeApplier (Apply stats to player)
│
├─ Meta / Save System
│  ├─ MetaProgressManager (Persistent resources)
│  ├─ SaveGame Handler
│  └─ RunSummaryData
│
├─ Camera System
│  ├─ CameraController (Top-down, fixed angle)
│  └─ No split-screen (shared view for all players)
│
├─ UI System
│  ├─ HUDController (Health, Ammo, Wave, Timer, Team Status)
│  ├─ LobbyController (2v2 match setup)
│  ├─ MenuController (Pause, Game Over)
│  └─ ScreenManager (Scene transitions)
│
└─ Audio System
   ├─ SFXPlayer (with pooling)
   ├─ MusicManager (looping)
   └─ VolumeController
```

---

## 🔌 Communication Patterns

### **Pattern 1: Events (Observer)**

```csharp
public interface ICombatEvents
{
    event System.Action<int> OnEnemyKilled;     // damage dealt
    event System.Action<int> OnDamageTaken;     // damage received
    event System.Action<WeaponData> OnWeaponSwap;
}

// Usage:
combatEvents.OnEnemyKilled += (dmg) => {
    audioSystem.PlaySFX("kill");
    lootSystem.TrySpawnDrop(position, enemyType);
};
```

### **Pattern 2: Interfaces (Dependency)**

```csharp
public class VehicleController : MonoBehaviour
{
    private IInputHandler input;
    private IVehicleMovement movement;
    private ICombatEvents combat;

    [Inject]
    public void Construct(IInputHandler input, IVehicleMovement movement, ICombatEvents combat)
    {
        this.input = input;
        this.movement = movement;
        this.combat = combat;
    }
}
```

### **Pattern 3: ScriptableObject Config**

```csharp
[CreateAssetMenu(menuName = "Game/Config")]
public class GameConfig : ScriptableObject
{
    public float playerSpeedMultiplier = 1.0f;
    public int maxHealthBase = 100;
    public List<WeaponData> availableWeapons;
    // ... all tunable parameters
}

// Access:
public class CombatSystem : MonoBehaviour
{
    [SerializeField] private GameConfig config;
    
    void Start()
    {
        maxDamage = config.maxHealthBase;
    }
}
```

---

## 🌐 Multiplayer Architecture

### **Session Flow**

1) Lobby -> Session setup (2v2 match)
2) Arena load -> spawn vehicles (4 players total)
3) Waves -> loot -> upgrades
4) Extraction -> results

### **Networking Boundaries**

- Server owns AI, waves, loot, extraction
- Clients send input and receive state
- Server authoritative simulation
- Client input is commands only

### **Network Components**

```csharp
// Client sends input commands
public struct InputCommand : IComponentData
{
    public float2 movement;
    public float2 aim;
    public bool firePrimary;
    public bool fireSecondary;
    public int playerId;
}

// Server processes commands and replicates state
public struct VehicleState : IComponentData
{
    public float3 position;
    public quaternion rotation;
    public float health;
    public float armor;
}

// Server owns enemy AI and wave spawning
public struct EnemyState : IComponentData
{
    public float3 position;
    public quaternion rotation;
    public float health;
    public EnemyType type;
}
```

### **Replication Strategy**

- Vehicle positions: Continuous sync (interpolated)
- Health/Stats: On change (delta compression)
- Weapon fire: Command-based (client predicts, server confirms)
- Enemy positions: Server authoritative, replicated to clients
- Loot spawns: Server authoritative
- Wave progression: Server authoritative

---

## 🎯 Key Systems (Detailed)

### **1. Vehicle System (Multiplayer)**

**Components:**
- `VehicleController`: Input (WASD) → Movement velocity (client-side prediction)
- `VehicleMovement`: Physics-based or kinematic movement (server authoritative)
- `VehicleStats`: Health, Armor, Speed multiplier (synced)
- `VehicleDamageReceiver`: Implements IDamageReceiver interface (server validates)

**Behavior (Client):**
```csharp
public class VehicleController : MonoBehaviour
{
    [SerializeField] private float maxSpeed = 20f;
    [SerializeField] private float acceleration = 100f;
    private Vector3 velocity;
    private IInputHandler input;

    void Update()
    {
        // Client-side prediction
        Vector3 moveInput = input.GetMovement(); // (x, 0, z)
        velocity += moveInput * acceleration * Time.deltaTime;
        velocity = Vector3.ClampMagnitude(velocity, maxSpeed);
        
        transform.Translate(velocity * Time.deltaTime);
        
        // Send input command to server
        SendInputCommand(moveInput, input.GetAim(), input.GetFirePrimary(), input.GetFireSecondary());
    }
    
    // Server reconciliation
    public void ReconcileState(Vector3 serverPosition, Quaternion serverRotation)
    {
        // Smooth correction if drift detected
        transform.position = Vector3.Lerp(transform.position, serverPosition, 0.2f);
        transform.rotation = Quaternion.Lerp(transform.rotation, serverRotation, 0.2f);
    }
}
```

**Server Authority:**
- Server validates all movement and combat
- Server replicates state to clients
- Clients interpolate received state

---

### **2. Horde Director & Spawning (Server Authoritative)**

**Components:**
- `HordeDirector`: Master spawner, wave logic (server only)
- `WaveManager`: Current wave state + difficulty (server only)
- `SpawnerController`: Enemy Spawn Volumes (server only)
- `DifficultyScaler`: Wave-based tuning, scales with player count

**Wave Definition (ScriptableObject):**
```csharp
[System.Serializable]
public class WaveData
{
    public int waveNumber;
    public List<EnemySpawnGroup> enemyGroups;   // List of {enemyType, count}
    public float difficulty = 1.0f;              // health/damage multiplier
    public float spawnRate = 5f;                 // enemies per second
    public float playerCountMultiplier = 0.3f;   // +30% per additional player
}
```

**Scaling:**
- Base budget per wave
- Add multiplier per player (e.g., +30% per additional player)
- Add difficulty ramp per minute

**Spawning Logic (Server Only):**
```csharp
public class HordeDirector : NetworkBehaviour
{
    private float spawnBudget = 0f;  // Accumulating budget
    private Queue<EnemyType> toSpawn;
    private int playerCount = 4;  // 2v2 = 4 players

    void Update()
    {
        if (!IsServer) return;  // Only server spawns
        
        float budgetMultiplier = 1f + (playerCount - 1) * 0.3f;  // +30% per extra player
        spawnBudget += currentWave.spawnRate * budgetMultiplier * Time.deltaTime;
        
        while (spawnBudget >= 1f && toSpawn.Count > 0)
        {
            SpawnEnemy(toSpawn.Dequeue());
            spawnBudget -= 1f;
            currentEnemyCount++;
        }
        
        // Check wave complete
        if (currentEnemyCount == 0 && toSpawn.Count == 0)
            AdvanceWave();
    }
    
    void SpawnEnemy(EnemyType type)
    {
        // Server spawns and replicates to clients
        GameObject enemy = Instantiate(enemyPrefab, GetRandomSpawnPosition(), Quaternion.identity);
        NetworkServer.Spawn(enemy);  // Replicate to clients
    }
}
```

---

### **3. Extraction System (Server Authoritative)**

**Components:**
- `ExtractionBeacon`: Spawns after fixed time window
- `ExtractionZone`: Collision zone for extraction
- `MatchEndManager`: Handles extraction or wipe conditions

**Extraction Logic:**
- Spawn after a fixed time window (e.g., 15 minutes)
- Visible beacon (server spawns and replicates)
- Ends match on team extraction or wipe
- Server validates extraction completion

---

### **4. Team System (2v2)**

**Components:**
- `TeamManager`: Manages 2 teams of 2 players
- `TeamState`: Score, alive count, extraction status
- `LobbyController`: 2v2 match setup, ready checks

**Team State:**
```csharp
public class TeamState
{
    public int teamId;
    public List<int> playerIds;
    public int aliveCount;
    public int score;
    public bool hasExtracted;
}
```

---

## 📐 Prefab Standard

**All Prefabs follow this structure:**

```
MyPrefab (Root)
├─ [Transform] Position, Rotation, Scale
├─ [Collider] For physics
├─ [Rigidbody] If physics-based
├─ [NetworkIdentity] If networked (UGS Netcode)
├─ Visuals (Child)
│  ├─ Mesh
│  ├─ Material
│  └─ Tint/Emissive (if needed)
├─ HP_* (Hardpoints, empty GameObjects)
│  ├─ HP_FirePoint
│  ├─ HP_CameraTarget
│  └─ HP_LootSpawn
├─ VFX_* (VFX Sub-Prefabs)
│  └─ VFX_ImpactSpark (Particle System, initially inactive)
└─ [Scripts]
   ├─ Main Controller
   └─ Event Handler
```

**Naming Conventions:**
- `HP_*` = Hardpoint (attach projectiles, cameras, effects)
- `VFX_*` = Visual Effect nodes
- `SFX_*` = Audio trigger points
- `LOD0, LOD1, LOD2` = Level-of-Detail meshes

---

## 🔄 State Synchronization

### **Interpolation**

- Client receives server state at tick rate (e.g., 20 Hz)
- Client interpolates between received states for smooth visuals
- Buffer received states to handle network jitter

### **Prediction & Reconciliation**

- Client predicts movement locally
- Server validates and corrects
- Client reconciles on server correction

---

**Nächster Schritt:** 05_DataModel_ScriptableObjects.md (Data Structure + SO Templates)
