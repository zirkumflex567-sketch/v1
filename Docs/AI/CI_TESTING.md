# CI & Testing Guide — WMA (Unity)

This repo should prefer **fast, deterministic checks**. The goal is to catch breakage early without slowing iteration.

---

## 1) What CI should guarantee

Minimum:
- C# compilation succeeds
- EditMode tests pass (if any)
- PlayMode smoke test passes (if available)
- No obvious package/manifest corruption

Optional (later):
- Build Windows player
- Run a performance smoke scene and record basic metrics

---

## 2) Local testing commands (examples)

Unity batchmode (paths differ by OS and install):
```bash
# EditMode tests
Unity.exe -batchmode -quit -projectPath . -runTests -testPlatform editmode -logFile -

# PlayMode tests
Unity.exe -batchmode -quit -projectPath . -runTests -testPlatform playmode -logFile -
```

Tip: If tests are slow, reduce scene loading and avoid real-time waits.

---

## 3) Writing good PlayMode tests

- Prefer deterministic setups:
  - fixed random seed
  - known spawn counts
- Avoid flaky timers:
  - use fixed frame counts instead of seconds when possible
- Fail with actionable messages:
  - include object names and expected state

---

## 4) Build determinism rules

- Pin Unity version (ProjectVersion.txt).
- Pin packages (Packages/manifest.json + lock).
- Avoid downloading dependencies inside CI steps without caching.

---

## 5) “Definition of Done” for tests

If you add a new gameplay system:
- add at least one test or smoke harness
- ensure it runs in batchmode

