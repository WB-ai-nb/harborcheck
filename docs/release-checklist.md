# Release Checklist

## Before Commit

- [ ] `moon fmt`
- [ ] `moon check --deny-warn`
- [ ] `moon build`
- [ ] `moon test --deny-warn`
- [ ] `moon fmt --check`
- [ ] `moon info`
- [ ] `moon run cmd/main`
- [ ] `moon run examples/basic`
- [ ] Confirm effective MoonBit source lines stay above 4000.
- [ ] Confirm identity remains `武步 / 19733880451 / wubu1234@qq.com / WB-ai-nb`.
- [ ] Confirm docs and code use `WB-ai-nb/pantrycalc`.

## Mooncakes

- [x] `moon publish --dry-run`
- [x] `moon publish`
- [x] Verify <https://mooncakes.io/api/v0/manifest/WB-ai-nb/pantrycalc>
- [x] Verify docs page <https://mooncakes.io/docs/WB-ai-nb/pantrycalc>
- [x] Confirm latest release `WB-ai-nb/pantrycalc@0.1.1` build succeeds.

## GitHub

- [x] Commit with `WB-ai-nb <wubu1234@qq.com>`.
- [x] Push without changing GitHub Desktop login.
- [x] Verify default branch contains PantryCalc README and source.
- [x] Verify GitHub Actions latest run succeeds.
