# Test Record

## 2026-08-18 Final Acceptance Verification

Environment:

- MoonBit: `moon 0.1.20260803`
- moonc: `v0.10.6+80dc50f24`
- Target: default `wasm`

Commands:

```bash
moon check --deny-warn
moon build
moon test --deny-warn
moon fmt --check
moon info
moon run examples/basic
moon run cmd/main
moon publish --dry-run
moon publish
```

Result:

- `moon check --deny-warn`: passed.
- `moon build`: passed.
- `moon test --deny-warn`: 22 tests passed, 0 failed.
- `moon fmt --check`: passed.
- `moon info`: passed and generated `pkg.generated.mbti` API interface files.
- `examples/basic`: printed audit report `100/100 ready`, package `WB-ai-nb/docproof-harbor`, and doc proof `ready`.
- `cmd/main`: printed `HarborCheck ready 100/100`, package `WB-ai-nb/docproof-harbor`, and `doc-proof=ready`.
- `moon publish --dry-run`: server returned `202 Accepted` and reported dry run completed for `WB-ai-nb/docproof-harbor` version `0.1.2`.
- `moon publish`: server returned `200 OK`.
- Mooncakes manifest: `https://mooncakes.io/api/v0/manifest/WB-ai-nb/docproof-harbor`, `has_package=true`, `build_status=success`.
- GitHub repository default branch: `main`.
- GitHub Actions: `https://github.com/WB-ai-nb/harborcheck/actions`, latest default-branch run verified as `success`.

## 2026-08-17 Local Verification

Environment:

- MoonBit: `moon 0.1.20260803`
- Target: default `wasm`

Commands:

```bash
moon check --deny-warn
moon build
moon test --deny-warn
moon fmt --check
moon run examples/basic
moon run cmd/main
```

Result:

- `moon check --deny-warn`: passed.
- `moon build`: passed.
- `moon test --deny-warn`: 22 tests passed, 0 failed.
- `moon fmt --check`: passed.
- `examples/basic`: printed audit report `100/100 ready` and doc proof `ready`.
- `cmd/main`: printed `HarborCheck ready 100/100` and `doc-proof=ready`.

## 2026-08-10 Local Verification

Environment:

- MoonBit: `moon 0.1.20260803`
- Target: default `wasm`

Commands:

```bash
moon check
moon build
moon test
moon run examples/basic
moon run cmd/main
```

Result:

- `moon test`: 20 tests passed, 0 failed.
- `examples/basic`: printed a Markdown audit report.
- `cmd/main`: printed `HarborCheck ready 100/100`.
