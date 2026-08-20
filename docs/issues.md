# Issue Record

## HC-001 Package Identity Consistency

- Problem: Mooncakes owner/package, README and `moon.mod` can drift.
- Decision: Parse `moon.mod` and compare it with snapshot metadata.
- Status: Implemented in 0.1.0.

## HC-002 README Completeness

- Problem: Reviewers need purpose, install, usage, API, scope, tests and license in one place.
- Decision: Use keyword and heading evidence instead of full Markdown parsing.
- Status: Implemented in 0.1.0.

## HC-003 CI Reproducibility

- Problem: A project may have tests but no automatic reviewer-visible workflow.
- Decision: Check for MoonBit installation plus `moon check`, `moon build`, `moon test` and smoke run commands.
- Status: Implemented in 0.1.0.

## HC-004 Report Export

- Problem: Humans need Markdown, integrations need JSON.
- Decision: Provide both exporters from the same `AuditReport`.
- Status: Implemented in 0.1.0.

## HC-005 README Example Proof

- Problem: README examples may look complete but fail to show a runnable MoonBit shape.
- Decision: Add `extract_doc_snippets` and `doc_proof` to identify fenced MoonBit examples with runnable signals.
- Status: Implemented in 0.1.1.

## HC-006 Source Provenance Proof

- Problem: Code, data, assets or generated text can be reused without clear source and license evidence.
- Decision: Add `SourceEvidence` records and report unclear origin or license issues.
- Status: Implemented in 0.1.1.

## HC-007 Project Boundary Adjustment

- Problem: A broad release-readiness description can overlap with other release-audit tools.
- Decision: Make README example verification and provenance proof the primary scope; keep submission checklist checks as auxiliary functionality.
- Status: Implemented in 0.1.1.

## HC-008 Initial Review Overlap Correction

- Problem: The old HarborCheck submission overlapped with an existing Mooncakes package and did not explain the extension relationship.
- Decision: Reposition the project as ReviewProof, disclose the related prior work, and make review-feedback correction the primary API boundary.
- Status: Implemented in 0.2.0.

## HC-009 Resubmission Evidence Dossier

- Problem: A corrected proposal needs more than a short response; reviewers need proof paths, a traceable timeline and risk closure.
- Decision: Add dossier records, dossier scoring, Markdown exports and tests for missing evidence and unresolved high risk.
- Status: Implemented in 0.3.0.

## HC-010 Non-Duplication Boundary Matrix

- Problem: The repository path still contains harborcheck for history, which could confuse reviewers even after the package and API were corrected.
- Decision: Add `BoundaryMatrix` and `BoundaryReport` to explicitly separate prior-work overlap, auxiliary compatibility, new contribution and out-of-scope claims.
- Status: Implemented in 0.3.1.
