# Registre des vérifications

Les entrées sont ajoutées exclusivement par `gate-verification-registry.ps1`.

```json
{"verification_id":"4328b130-4834-4a4c-b805-4b73de582918","gate_id":"REGVER-001","date":"05/09/2026","verdict":"PASS","preuve":"PSScriptAnalyzer: syntax valid; exit code 0","tranche_id":"TRANCHE-REGVER"}
```

```json
{"verification_id":"961358ce-cf62-4fe5-9736-154a62ea6b5c","gate_id":"REGVER-001","date":"05/09/2026","verdict":"FAIL","preuve":"Test-Path .github/gate-verification-registry.md: False; exit code 1","tranche_id":"TRANCHE-REGVER"}
```

```json
{"verification_id":"d58f70f1-8768-453d-8fec-ff65ed9e6f4e","gate_id":"REGVER-002","date":"26/09/2026","verdict":"PASS","preuve":"validate-orphan-function-gate.tests.ps1: 4 cases PASS; AST PowerShell gate/tests/sync PASS; sync targeted DryRun PASS; sync/manifest integration PASS; no target writes","tranche_id":"HARNESS-TRANCHE-2"}
```

```json
{"verification_id":"878432ed-2bdc-4eb2-946d-b87b4c92929b","gate_id":"fonction-orpheline","date":"26/09/2026","verdict":"PASS","preuve":"CALL CHAIN: main [fixture.js:1] (entry point); main [fixture.js:1] --fixture.js:2--\u003e used [fixture.js:5]","tranche_id":"TRANCHE-ORPHELINE"}
```

```json
{"verification_id":"13533967-4f27-4d20-9f5a-100fa9022902","gate_id":"fonction-orpheline","date":"26/09/2026","verdict":"FAIL","preuve":"SCANNED ENTRY POINTS: main; no static call chain reaches orphan.","tranche_id":"TRANCHE-ORPHELINE"}
```

```json
{"verification_id":"1eb44455-8707-431d-9a10-a6b0c7a84be3","gate_id":"init-donnees","date":"06/10/2026","verdict":"PASS","preuve":"INIT-DATA-GATE PASS / Path: C:\\Users\\nicob\\AppData\\Local\\Temp\\init-gate-manual-2026-10-06\\S1 / Files: 1 | Reads: 1 | Inits: 1 / PROOF: Clients read fixture.js:1 \u003c- init fixture.js:1","tranche_id":"HARNESS-TRANCHE-3"}
```

```json
{"verification_id":"4e9e7734-f6d4-4989-be04-2b2adf9c0b6c","gate_id":"init-donnees","date":"06/10/2026","verdict":"FAIL","preuve":"INIT-DATA-GATE FAIL / Path: C:\\Users\\nicob\\AppData\\Local\\Temp\\init-gate-manual-2026-10-06\\S2 / Files: 1 | Reads: 1 | Inits: 0 / MISSING-INIT: sheet Orders fixture.js:1","tranche_id":"HARNESS-TRANCHE-3"}
```
