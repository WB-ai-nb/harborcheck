# ReviewProof Design

## Goal

ReviewProof turns review feedback and resubmission evidence into deterministic MoonBit data checks. The library is intentionally pure: it does not read files, call GitHub, call Mooncakes or shell out to `moon`. This keeps the core reusable in CLI tools, CI jobs, web pages and tests.

The 0.2.0 design responds to the initial-review overlap notice by making related prior work a first-class data model instead of hiding it in prose. The 0.3.0 design adds a second boundary for evidence dossiers, so the corrected submission can show not only what changed but also where the proof lives, when it was corrected and which risks are closed. The 0.3.1 design adds a non-duplication boundary matrix to separate old overlap, auxiliary compatibility, new ReviewProof contributions and explicit out-of-scope claims.

## Core Boundary

The primary correction boundary is `review_feedback_response(feedback)`. The acceptance-facing dossier boundary is `resubmission_dossier(profile)`. The anti-duplication boundary is `boundary_matrix_report(matrix)`.

External adapters provide review notices, Mooncakes package records, Markdown text and source records. ReviewProof is responsible for:

- recording related prior work and overlap scope;
- checking whether the relation statement names the similar package;
- checking whether enough implemented differentiators are supported by files or tests;
- generating a reviewer-facing correction brief;
- generating a resubmission evidence dossier with required proof, timeline and risk closure;
- generating a non-duplication matrix that explains the retained repository name and the corrected project boundary;
- extracting fenced code blocks as auxiliary evidence;
- checking source and license evidence as auxiliary evidence;
- validating a project snapshot against acceptance-oriented rules;
- exporting Markdown and JSON summaries.

## Data Model

- `PriorWork`: similar package, version, repository, license, overlap and relation.
- `ExtensionEvidence`: feature, implementation, proof, value and completed state.
- `ReviewFeedback`: the raw review notice plus prior-work and extension evidence.
- `ReviewResponse`: verdict, score, risk level and findings.
- `DossierProfile`: applicant, package, review notice, evidence matrix, correction timeline and risk register.
- `DossierReport`: dossier verdict, score, missing evidence count, unresolved risk count, sections, actions and findings.
- `BoundaryMatrix`: prior-work disclosure, repository-name note and role-labeled capability rows.
- `BoundaryReport`: duplicate-risk verdict, contribution counts and boundary findings.
- `ProjectSnapshot`, `DocProofReport` and `IdentityReport`: supporting evidence for README, release and identity checks.

## Why not a generic parser

The project does not try to be a complete Markdown parser, command executor or package search engine. Those are broad and unsafe surfaces. ReviewProof focuses on the subset needed to prove that MoonBit resubmission materials are honest, testable and reviewable.

## Differentiation

Release-oriented tools usually automate versioning, publishing, repository inspection or package readiness scoring. README proof tools usually inspect documentation snippets and source records. ReviewProof is narrower in a different direction: it models review-feedback correction, overlap disclosure, implemented differentiator evidence and resubmission dossier proof, then keeps README, identity and release checklist checks as supporting evidence.
