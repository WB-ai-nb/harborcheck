# Release Checklist

Status on 2026-08-20: completed for `WB-ai-nb/reviewproof-kit` version `0.3.1`.

- Confirm GitHub repository is public: `https://github.com/WB-ai-nb/harborcheck`.
- Confirm `moon.mod` has `name = "WB-ai-nb/reviewproof-kit"`.
- Confirm `moon.mod` has `repository = "https://github.com/WB-ai-nb/harborcheck.git"`.
- Confirm README title and submission document describe the project as review feedback correction and resubmission proof.
- Confirm README, SUBMISSION and `docs/review-response.md` disclose related prior work `EJJ-ai-nb/harborcheck`.
- Confirm no other applicant name, account, email or unrelated project identity appears in repository files.
- Confirm effective MoonBit source lines are above 4,000; current local count is 5,024.
- Confirm retained repository name `harborcheck` is explained as traceability, not current project scope.
- Confirm `moon run cmd/main` prints `identity-proof=consistent`, `review-proof=resubmit-ready`, `dossier=dossier-ready` and `boundary=distinct`.
- Confirm `git log` on the submitted branch shows `WB-ai-nb <wubu1234@qq.com>` as author and committer.
- Run `moon check`.
- Run `moon build`.
- Run `moon test`.
- Run `moon fmt --check`.
- Run `moon run examples/basic`.
- Run `moon run cmd/main`.
- Run `moon login` and make sure Mooncakes is logged in as `WB-ai-nb`.
- Run `moon publish --dry-run`.
- Run `moon publish`.
- Confirm `https://mooncakes.io/docs/WB-ai-nb/reviewproof-kit`.
- Confirm `https://mooncakes.io/api/v0/manifest/WB-ai-nb/reviewproof-kit` returns `build_status=success`.
