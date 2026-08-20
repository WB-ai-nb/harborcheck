# Research Notes

Date: 2026-08-20

## Mooncakes Search

Checked Mooncakes package manifests for the project and the overlap target named in the initial-review notice.

- The short keyword `harborcheck` is not unique on Mooncakes.
- The official review notice identified `EJJ-ai-nb/harborcheck@0.1.2` as highly overlapping with the old HarborCheck submission.
- `EJJ-ai-nb/harborcheck` is treated as related prior work and disclosed in README, SUBMISSION and `docs/review-response.md`.
- New package name selected for the corrected scope: `WB-ai-nb/reviewproof-kit`.
- Version 0.3.0 expands the corrected scope with a MoonBit-native resubmission dossier model rather than returning to the old same-scope checklist.
- Version 0.3.1 adds a non-duplication boundary matrix so the retained `harborcheck` repository path cannot be mistaken for the old project scope.

## Related Prior Work

- Package: `EJJ-ai-nb/harborcheck`
- Repository: `https://github.com/EJJ-ai-nb/harborcheck.git`
- License: MIT
- Overlap scope: README example verification, provenance notes and Mooncakes release checklist ideas.

This project does not claim the overlapping HarborCheck-style checklist as the new contribution.

## Differentiation

ReviewProof is not a general release automation CLI, package publisher, repository crawler, TOML parser, YAML parser, full Markdown parser or another same-scope HarborCheck clone.

ReviewProof now focuses on one primary boundary: review-feedback correction and resubmission proof for MoonBit hackathon packages. It validates evidence that is easy to miss after an initial rejection:

- related prior-work disclosure;
- overlap scope and license statement;
- relation statement between this project and the similar package;
- implemented differentiators with code, tests and documentation evidence;
- reviewer-facing Markdown correction brief;
- resubmission evidence dossier with proof paths, timeline events and risk closure;
- non-duplication matrix that separates overlap, auxiliary compatibility, new contribution and out-of-scope rows;
- auxiliary README example, identity and Mooncakes evidence.

This keeps ReviewProof complementary to packages that inspect README examples or package release materials. The reusable value is in proving that a resubmission has handled overlap feedback honestly and concretely.

## Naming Decision

The public package name `WB-ai-nb/reviewproof-kit` is used for the corrected submission. The GitHub repository remains `WB-ai-nb/harborcheck` because it already contains the traceable development history, but the README, proposal, Mooncakes package name and public API now make the corrected ReviewProof boundary explicit.
