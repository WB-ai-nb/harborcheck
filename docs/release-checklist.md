# Release Checklist

Status on 2026-08-20: completed for `WB-ai-nb/reviewproof-kit` version `0.2.0`.

- Confirm GitHub repository is public: `https://github.com/WB-ai-nb/harborcheck`.
- Confirm `moon.mod` has `name = "WB-ai-nb/reviewproof-kit"`.
- Confirm `moon.mod` has `repository = "https://github.com/WB-ai-nb/harborcheck.git"`.
- Confirm README title and submission document describe the project as review feedback correction and resubmission proof.
- Confirm README, SUBMISSION and `docs/review-response.md` disclose related prior work `EJJ-ai-nb/harborcheck`.
- Confirm no other applicant name, account, email or unrelated project identity appears in repository files.
- Confirm `moon run cmd/main` prints `identity-proof=consistent` and `review-proof=resubmit-ready`.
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
