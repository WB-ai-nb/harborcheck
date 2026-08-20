# Changelog

## 0.3.1 - 2026-08-20

- Added `BoundaryRole`, `BoundaryItem`, `BoundaryMatrix`, `BoundaryFinding` and `BoundaryReport`.
- Added `boundary_matrix_report`, `boundary_matrix_markdown`, `boundary_summary_line` and `example_boundary_matrix`.
- Added CLI and example output for `boundary=distinct`.
- Added tests for a passing non-duplication boundary and an unsupported new claim.
- Documented why the GitHub repository path still contains `harborcheck`: it preserves contest-period traceability, while the submitted package and API are ReviewProof.
- Reached 5,024 effective MoonBit source lines.

## 0.3.0 - 2026-08-20

- Added `DossierEvidence`, `DossierTimelineEvent`, `DossierRisk`, `DossierProfile`, `DossierReport` and related constructors.
- Added `resubmission_dossier`, `resubmission_dossier_markdown`, `dossier_profile_from_review`, `example_dossier_profile` and dossier table exporters.
- Wired dossier output into `cmd/main` and `examples/basic`.
- Unified runnable examples and tests to the applicant identity `武步 / 19733880451 / wubu1234@qq.com / WB-ai-nb`.
- Added tests for complete dossier readiness, missing required evidence, unresolved high risk and dossier Markdown tables.
- Reached 4,470 effective MoonBit source lines by adding real dossier functionality and tests.

## 0.2.0 - 2026-08-20

- Repositioned the project from HarborCheck to ReviewProof after initial-review overlap feedback.
- Added explicit related-prior-work disclosure for `EJJ-ai-nb/harborcheck`.
- Added `PriorWork`, `ExtensionEvidence`, `ReviewFeedback`, `ReviewFinding` and `ReviewResponse`.
- Added `review_feedback_response`, `review_feedback_markdown` and `example_review_feedback`.
- Added tests for missing prior-work disclosure and completed differentiation evidence.
- Changed Mooncakes package name to `WB-ai-nb/reviewproof-kit`.
- Updated README, submission proposal, design notes, research notes and resubmission response material.

## 0.1.2 - 2026-08-17

- Fixed the README minimum example fence so Mooncakes documentation rendering can parse the nested Markdown sample safely.
- Republished the adjusted documentation-proof package metadata.

## 0.1.1 - 2026-08-17

- Repositioned the project as a README example verifier and open-source provenance proof toolkit.
- Added `DocSnippet`, `SourceEvidence` and `DocProofReport`.
- Added Markdown fenced code block extraction for README / docs examples.
- Added runnable MoonBit example signal detection.
- Added provenance checks for source origin and license clarity.
- Added Markdown export for document proof reports.
- Added tests for runnable README examples and unclear external provenance.
- Updated README, submission document, API notes, design notes and research notes.

## 0.1.0 - 2026-08-10

- Added MoonBit-native project snapshot model.
- Added snapshot bundle parser for external repository collectors.
- Added public rule catalog and catalog Markdown export.
- Added `moon.mod` metadata extraction and validation.
- Added README, CI, test, example, Git trace, Mooncakes and license audit rules.
- Added Markdown and JSON report exporters.
- Added actionable repair steps and release checklist export.
- Added runnable `examples/basic` and `cmd/main` smoke entry.
- Added blackbox and whitebox tests for valid, invalid, boundary and export paths.
