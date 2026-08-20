# Test Record

## 2026-08-20 0.3.1 Non-Duplication Boundary Verification

Environment:

- MoonBit: `moon 0.1.20260819`
- moonc: `v0.10.9+6e6c44045`
- Target: default `wasm`

Commands:

```bash
moon version --all
moon info
moon fmt --check
moon check --deny-warn
moon build
moon test --deny-warn
moon run cmd/main
moon run examples/basic
moon package --list
moon publish --dry-run
moon publish
```

Result:

- Effective MoonBit source scale: 5,024 non-empty, non-comment `.mbt` lines outside `_build` and `.git`.
- `moon info`: passed and generated current package interface files.
- `moon fmt --check`: passed.
- `moon check --deny-warn`: passed.
- `moon build`: passed.
- `moon test --deny-warn`: 32 tests passed, 0 failed.
- `cmd/main`: printed package `WB-ai-nb/reviewproof-kit`, `doc-proof=ready`, `identity-proof=consistent`, `review-proof=resubmit-ready`, `dossier=dossier-ready score=100 evidence=9/9 missing=0 risks=0`, and `boundary=distinct score=100 risk=low new=4 incomplete=0`.
- `examples/basic`: printed `ReviewProof Resubmission Brief`, `ReviewProof Dossier` and `ReviewProof Non-Duplication Boundary`; boundary output explains that the repository path remains `harborcheck` only for contest-period traceability.
- `moon package --list`: passed and produced `_build/publish/WB-ai-nb-reviewproof-kit-0.3.1.zip`.
- `moon publish --dry-run`: local package validation passed, extracted package check passed, and the server returned `202 Accepted` with dry-run completed successfully for version `0.3.1`.
- `moon publish`: local package validation passed, extracted package check passed, and the server returned `200 OK`.
- Mooncakes online verification: `https://mooncakes.io/api/v0/manifest/WB-ai-nb/reviewproof-kit` returned package `WB-ai-nb/reviewproof-kit`, version `0.3.1`, `has_package=true`, and `build_status=success`.
- Correction documents: README, SUBMISSION, `docs/review-response.md` and `docs/research.md` explicitly disclose `EJJ-ai-nb/harborcheck` as related prior work, explain the corrected ReviewProof scope, and document the non-duplication boundary.

## 2026-08-20 0.3.0 Dossier and Scale Verification

Environment:

- MoonBit: `moon 0.1.20260819`
- moonc: `v0.10.9+6e6c44045`
- Target: default `wasm`

Commands:

```bash
moon version --all
moon info
moon fmt --check
moon check --deny-warn
moon build
moon test --deny-warn
moon run cmd/main
moon run examples/basic
moon package --list
moon publish --dry-run
moon publish
```

Result:

- Effective MoonBit source scale: 4,470 non-empty, non-comment `.mbt` lines outside `_build` and `.git`.
- `moon info`: passed and generated current package interface files.
- `moon fmt --check`: passed.
- `moon check --deny-warn`: passed.
- `moon build`: passed.
- `moon test --deny-warn`: 30 tests passed, 0 failed.
- `cmd/main`: printed package `WB-ai-nb/reviewproof-kit`, `doc-proof=ready`, `identity-proof=consistent`, `review-proof=resubmit-ready`, and `dossier=dossier-ready score=100 evidence=7/7 missing=0 risks=0`.
- `examples/basic`: printed `ReviewProof Resubmission Brief` and `ReviewProof Dossier`; dossier output records applicant `武步`, contact `19733880451 / wubu1234@qq.com`, package `WB-ai-nb/reviewproof-kit`, seven complete evidence records and zero unresolved risks.
- `moon package --list`: passed and produced `_build/publish/WB-ai-nb-reviewproof-kit-0.3.0.zip`.
- `moon publish --dry-run`: local package validation passed, extracted package check passed, and the server returned `202 Accepted` with dry-run completed successfully for version `0.3.0`.
- `moon publish`: local package validation passed, extracted package check passed, and the server returned `200 OK`.
- Mooncakes online verification: `https://mooncakes.io/api/v0/manifest/WB-ai-nb/reviewproof-kit` returned package `WB-ai-nb/reviewproof-kit`, version `0.3.0`, `has_package=true`, and `build_status=success`.
- Correction documents: README, SUBMISSION and `docs/review-response.md` explicitly disclose `EJJ-ai-nb/harborcheck` as related prior work, explain the corrected ReviewProof scope, and document the dossier evidence boundary.

## 2026-08-20 Resubmission Correction Verification

Environment:

- MoonBit: `moon 0.1.20260814`
- moonc: `v0.10.8+8606a5800`
- Target: default `wasm`

Commands:

```bash
moon info
moon fmt --check
moon check --deny-warn
moon build
moon test --deny-warn
moon run cmd/main
moon run examples/basic
moon package --list
moon publish --dry-run
moon publish
```

Result:

- `moon info`: passed and generated `pkg.generated.mbti`.
- `moon fmt --check`: passed.
- `moon check --deny-warn`: passed.
- `moon build`: passed.
- `moon test --deny-warn`: 26 tests passed, 0 failed.
- `cmd/main`: printed package `WB-ai-nb/reviewproof-kit`, `doc-proof=ready`, `identity-proof=consistent`, and `review-proof=resubmit-ready`.
- `examples/basic`: printed `ReviewProof Resubmission Brief` with `Verdict: resubmit-ready`, related prior work `EJJ-ai-nb/harborcheck`, and four implemented extension evidence records.
- `moon package --list`: passed and produced `_build/publish/WB-ai-nb-reviewproof-kit-0.2.0.zip`.
- `moon publish --dry-run`: local package validation passed, extracted package check passed, and the server returned `202 Accepted` with dry-run completed successfully.
- `moon publish`: local package validation passed, extracted package check passed, and the server returned `200 OK`.
- Mooncakes online verification: `https://mooncakes.io/api/v0/manifest/WB-ai-nb/reviewproof-kit` returned package `WB-ai-nb/reviewproof-kit`, version `0.2.0`, `has_package=true`, and `build_status=success`.
- Correction documents: README, SUBMISSION and `docs/review-response.md` explicitly disclose `EJJ-ai-nb/harborcheck` as related prior work and explain the corrected ReviewProof scope.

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
moon publish
```

Result:

- `moon info`: passed and generated `pkg.generated.mbti`.
- `moon fmt --check`: passed.
- `moon check --deny-warn`: passed.
- `moon build`: passed.
- `moon test --deny-warn`: 24 tests passed, 0 failed.
- `examples/basic`: printed audit report `100/100 ready`, identity proof `consistent`, and doc proof `ready`.
- `cmd/main`: printed package `WB-ai-nb/reviewproof-kit`, `doc-proof=ready`, and `identity-proof=consistent`.
- `moon package --list`: passed and produced `_build/publish/WB-ai-nb-reviewproof-kit-0.1.2.zip`.
- `moon publish --dry-run`: local package validation passed, extracted package check passed, and the server returned `202 Accepted` with dry-run completed successfully.
- `moon publish`: local package validation passed, extracted package check passed, and the server returned `200 OK`.
- GitHub remote verification: `WB-ai-nb/harborcheck` is public, default branch is `main`, latest CI conclusion is `success`, and latest remote commit author is `WB-ai-nb <wubu1234@qq.com>`.
- Mooncakes login verification: authenticated username was `WB-ai-nb`.
- Mooncakes online verification: `https://mooncakes.io/api/v0/manifest/WB-ai-nb/reviewproof-kit` returned package `WB-ai-nb/reviewproof-kit`, version `0.1.2`, `has_package=true`, and `build_status=success`.

Required follow-up: none for the repository acceptance checklist.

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
- `examples/basic`: printed audit report `100/100 ready`, package `WB-ai-nb/reviewproof-kit`, and doc proof `ready`.
- `cmd/main`: printed `ReviewProof ready 100/100`, package `WB-ai-nb/reviewproof-kit`, and `doc-proof=ready`.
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
- `cmd/main`: printed `ReviewProof ready 100/100` and `doc-proof=ready`.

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
- `cmd/main`: printed `ReviewProof ready 100/100`.
