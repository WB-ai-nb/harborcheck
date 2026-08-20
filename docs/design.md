# ReviewProof Design

## Goal

ReviewProof turns review feedback and resubmission evidence into deterministic MoonBit data checks. The library is intentionally pure: it does not read files, call GitHub, call Mooncakes or shell out to `moon`. This keeps the core reusable in CLI tools, CI jobs, web pages and tests.

The 0.2.0 design responds to the initial-review overlap notice by making related prior work a first-class data model instead of hiding it in prose.

## Core Boundary

The primary boundary is now `review_feedback_response(feedback)`.

External adapters provide review notices, Mooncakes package records, Markdown text and source records. ReviewProof is responsible for:

- recording related prior work and overlap scope;
- checking whether the relation statement names the similar package;
- checking whether enough implemented differentiators are supported by files or tests;
- generating a reviewer-facing correction brief;
- extracting fenced code blocks as auxiliary evidence;
- checking source and license evidence as auxiliary evidence;
- validating a project snapshot against acceptance-oriented rules;
- exporting Markdown and JSON summaries.

## Data Model

- `PriorWork`: similar package, version, repository, license, overlap and relation.
- `ExtensionEvidence`: feature, implementation, proof, value and completed state.
- `ReviewFeedback`: the raw review notice plus prior-work and extension evidence.
- `ReviewResponse`: verdict, score, risk level and findings.
- `ProjectSnapshot`, `DocProofReport` and `IdentityReport`: supporting evidence for README, release and identity checks.

## Why not a generic parser

The project does not try to be a complete Markdown parser, command executor or package search engine. Those are broad and unsafe surfaces. ReviewProof focuses on the subset needed to prove that MoonBit resubmission materials are honest, testable and reviewable.

## Differentiation

Release-oriented tools usually automate versioning, publishing, repository inspection or package readiness scoring. README proof tools usually inspect documentation snippets and source records. ReviewProof is narrower in a different direction: it models review-feedback correction, overlap disclosure and implemented differentiator evidence, then keeps README, identity and release checklist checks as supporting evidence.
