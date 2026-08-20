# API Notes

## Review Feedback Model

`review_feedback_response` is the main boundary for resubmission after an overlap or duplicate-scope review notice.

Important types:

- `PriorWork`: one related package or prior project, including package id, version, repository, license, overlap scope and relation.
- `ExtensionEvidence`: one implemented differentiator, with implementation file, proof material and user value.
- `ReviewFeedback`: the review notice, applicant package, repository, related prior work, relation statement, extension evidence and deadline.
- `ReviewResponse`: verdict, score, overlap risk, implemented extension count and reviewer-facing findings.

## Review Feedback Functions

- `review_feedback_response(feedback)` checks whether a resubmission has prior-work disclosure, a relation statement and enough implemented differentiators.
- `review_feedback_markdown(feedback)` renders a resubmission brief for README, proposal or reviewer replies.
- `example_review_feedback()` returns this project's concrete correction case for the `EJJ-ai-nb/harborcheck` overlap feedback.

Verdicts:

- `resubmit-ready`: related prior work is disclosed, the relation is explained and at least three implemented differentiators have evidence.
- `needs-remediation`: the resubmission still lacks disclosure, relation explanation or implemented evidence.

## Resubmission Dossier Model

`resubmission_dossier` is the reviewer-facing evidence dossier boundary added in 0.3.0. It checks whether a corrected submission has enough proof to support a second review after overlap feedback.

Important types:

- `DossierEvidence`: one proof record with id, title, source, proof path, summary, required flag and completion state.
- `DossierTimelineEvent`: one dated correction step linked to an evidence id.
- `DossierRisk`: one overlap, renaming-only or material-gap risk with mitigation and resolved state.
- `DossierProfile`: applicant, contact, project, package, repository, deadline, review notice, relation statement, evidence, timeline and risks.
- `DossierReport`: verdict, score, readiness, counts, sections, actions and findings.

## Resubmission Dossier Functions

- `dossier_profile_from_review(feedback)` converts a `ReviewFeedback` record into a dossier profile.
- `example_dossier_profile()` returns this project's concrete dossier for the corrected `WB-ai-nb/reviewproof-kit` submission.
- `resubmission_dossier(profile)` checks required evidence, correction timeline and unresolved risks.
- `resubmission_dossier_markdown(profile)` renders a complete Markdown evidence dossier.
- `evidence_table_markdown(evidence)`, `risk_register_markdown(risks)` and `timeline_markdown(events)` render reviewer-friendly tables.
- `dossier_summary_line(report)` returns a compact CLI/CI status line.

Verdicts:

- `dossier-ready`: all required evidence is complete, high risks are closed and the score is at least 90.
- `needs-dossier-work`: required evidence, relation material or risk closure is still missing.

## Non-Duplication Boundary Model

`boundary_matrix_report` is the anti-repeat-submission boundary added in 0.3.1. It makes the project's relationship to a named prior package explicit enough for review materials and CI output.

Important types:

- `BoundaryRole`: `RelatedPriorWork`, `AuxiliaryCompatibility`, `NewContribution` or `OutOfScope`.
- `BoundaryItem`: one claim row with role, related package, implementation, proof and reviewer note.
- `BoundaryMatrix`: project, package, repository, related prior work, repository-name note and boundary rows.
- `BoundaryReport`: verdict, score, duplicate risk, contribution counts and findings.

Functions:

- `example_boundary_matrix()` returns this project's concrete non-duplication matrix.
- `boundary_matrix_report(matrix)` checks that related prior work is named and at least three new contribution rows have implementation and proof.
- `boundary_matrix_markdown(matrix)` renders reviewer-facing proof that the corrected project is not a same-scope HarborCheck clone.
- `boundary_summary_line(report)` returns a compact smoke-test line such as `boundary=distinct`.

Verdicts:

- `distinct`: prior work is disclosed, the repository name is explained, and enough implemented new contributions are documented.
- `boundary-risk`: the matrix still looks like a rename, lacks proof, or fails to separate overlap from new work.

## Doc Proof Model

`doc_proof` is the main boundary for README example verification and open-source provenance proof.

Important types:

- `DocSnippet`: one fenced Markdown code block, with index, language, body, label and runnable signal.
- `SourceEvidence`: one provenance record for owned code, third-party code, dataset, asset or generated text.
- `DocProofReport`: summary counts, verdict, snippets and source records.

## Doc Proof Functions

- `extract_doc_snippets(markdown)` extracts fenced code blocks from Markdown.
- `doc_proof(markdown, sources)` checks runnable MoonBit example signals and provenance clarity.
- `doc_proof_markdown(markdown, sources)` returns a Markdown proof report.
- `DocProofReport::to_markdown()` renders snippets and source evidence in reviewer-friendly form.

Verdicts:

- `ready`: at least one runnable MoonBit example signal and all source records are clear.
- `needs-examples`: no fenced code blocks were found.
- `needs-runnable-example`: snippets exist, but none look runnable as MoonBit examples.
- `needs-source-proof`: a source record is missing origin or license evidence.

## Snapshot Audit Model

`ProjectSnapshot` is the auxiliary submission-material boundary. A caller can collect repository files with any external tool, then pass their contents to ReviewProof without giving the library file-system or network access.

Important fields:

- `moon_mod`: raw `moon.mod` text;
- `readme`: raw `README.md` text;
- `ci_workflow`: raw GitHub Actions workflow text;
- `examples`, `tests`, `commands`: concise evidence strings for runnable examples, test paths and verification commands;
- `commit_count`, `repository_public`, `mooncakes_published`: submission trace signals.

## Snapshot Functions

- `parse_manifest(text)` extracts the Mooncakes identity and package metadata.
- `snapshot_from_bundle(text)` parses a simple `--- file: path` bundle format into a `ProjectSnapshot`.
- `rule_catalog()` returns the built-in rule metadata.
- `audit(snapshot)` returns an `AuditReport`.
- `audit_markdown(snapshot)` returns a Markdown report.
- `audit_json(snapshot)` returns a compact JSON summary.
- `release_checklist(snapshot)` returns actionable remediation steps.
- `example_snapshot()` returns a complete fixture for demos and smoke tests.

## Identity Proof Model

`SubmissionIdentity` captures the canonical applicant identity expected across submission text, GitHub repository links, git author settings and Mooncakes package metadata.

Important types:

- `SubmissionIdentity`: applicant name, contact fields, GitHub owner, repository name, Mooncakes owner and package name.
- `IdentityEvidence`: one observed value from submission materials, git config, `moon.mod` or repository URL.
- `IdentityReport`: score, verdict and per-field identity findings.

## Identity Functions

- `identity_consistency(identity, evidence)` compares arbitrary evidence records with a canonical identity.
- `acceptance_identity_report(identity, snapshot, submission_text)` builds identity evidence from a project snapshot and submission document.
- `acceptance_identity_markdown(identity, snapshot, submission_text)` renders a reviewer-friendly Markdown proof.
- `IdentityReport::has_mismatch()` returns true when any required identity field diverges.
- `IdentityReport::to_json()` exports compact machine-readable evidence.

Verdicts:

- `consistent`: all provided identity evidence matches the canonical applicant identity.
- `needs-review`: unknown evidence keys were supplied and should be reviewed.
- `identity-mismatch`: at least one required identity field is missing or inconsistent.

## Report Semantics

`AuditReport.score` starts at 100 and subtracts rule penalties. `ready` requires zero failed checks and a score of at least 90. `almost-ready` allows at most two failures and a score of at least 75. Everything else is `needs-work`.

`AuditReport::repair_steps()` filters the report to non-passing findings and marks failed checks as blocking. `AuditReport::to_release_checklist()` renders those steps as Markdown for maintainers.
