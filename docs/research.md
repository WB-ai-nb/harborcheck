# Research Notes

Date: 2026-08-18

## Mooncakes Search

Checked `https://mooncakes.io/api/v0/modules`.

- The short keyword `harborcheck` is no longer unique on Mooncakes.
- Exact final package name `WB-ai-nb/docproof-harbor` before final publication: 0.

Closest keyword groups found in Mooncakes:

- `audit`: packages tend to focus on audit rules, module checks or domain-specific validation.
- `release`: packages tend to focus on versioning, publish flow or release automation.
- `mooncakes`: packages include protocol helpers, examples or package workflow utilities.

## Differentiation

HarborCheck is not a general release automation CLI, package publisher, repository crawler, TOML parser, YAML parser or full Markdown parser.

HarborCheck now focuses on one primary boundary: documentation and provenance proof for MoonBit packages. It validates evidence that is easy to miss during review:

- fenced README / docs code blocks;
- MoonBit runnable example signals;
- owned code records;
- third-party source URL records;
- license clarity for code, data and assets;
- Markdown proof reports for maintainers;
- auxiliary checklist checks for CI, tests, examples and Mooncakes metadata.

This keeps HarborCheck complementary to packages that automate releases or inspect modules. The reusable value is in proving that documentation examples and source records are reviewable, not in taking over the publish process.

## Naming Decision

The public package name `WB-ai-nb/docproof-harbor` is used for the final submission so the Mooncakes identity stays unique. The project name `HarborCheck` is retained in the README and examples, but the meaning is narrowed: checking whether the materials entering a MoonBit project harbor have reproducible examples and clear provenance.
