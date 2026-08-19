# Test Record

## 2026-08-19 Local Acceptance Verification

Environment:

- MoonBit: `moon 0.1.20260814`
- moonc: `v0.10.8+8606a5800`
- Target: default `wasm`

Commands:

```bash
moon version --all
moon info
moon fmt --check
moon check --deny-warn
moon build
moon test --deny-warn
moon run examples/basic
moon run cmd/main
moon package --list
moon publish --dry-run
```

Result:

- `moon info`: passed and generated `pkg.generated.mbti`.
- `moon fmt --check`: passed.
- `moon check --deny-warn`: passed.
- `moon build`: passed.
- `moon test --deny-warn`: 24 tests passed, 0 failed.
- `examples/basic`: printed audit report `100/100 ready`, identity proof `consistent`, and doc proof `ready`.
- `cmd/main`: printed package `WB-ai-nb/docproof-harbor`, `doc-proof=ready`, and `identity-proof=consistent`.
- `moon package --list`: passed and produced `_build/publish/WB-ai-nb-docproof-harbor-0.1.2.zip`.
- `moon publish --dry-run`: local package validation passed, extracted package check passed, then server rejected because the authenticated Mooncakes user did not match `WB-ai-nb`.
- GitHub remote verification: `WB-ai-nb/harborcheck` is public, default branch is `main`, latest CI conclusion is `success`, and latest remote commit author is `WB-ai-nb <wubu1234@qq.com>`.
- Mooncakes online verification: `https://mooncakes.io/api/v0/manifest/WB-ai-nb/docproof-harbor` returned `404 Not Found`, so the package is not published yet.
- Mooncakes login verification: switching to `WB-ai-nb` was attempted, but password authentication did not succeed.

Required follow-up:

- Run `moon login` and switch Mooncakes to `WB-ai-nb`.
- Re-run `moon publish --dry-run`.
- Run `moon publish`.
- Confirm `https://mooncakes.io/api/v0/manifest/WB-ai-nb/docproof-harbor`.

## 2026-08-18 Previous Verification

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
- This record is superseded by the 2026-08-19 verification after identity history was rewritten and the identity proof feature was added.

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
