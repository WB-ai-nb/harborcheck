///|
test "valid snapshot is ready" {
  let report = @reviewproof.audit(@reviewproof.example_snapshot())
  @test.assert_eq(report.verdict, "ready")
  @test.assert_eq(report.score, 100)
  @test.assert_eq(report.metrics.fail_count, 0)
  assert_true(report.metrics.pass_count > 20)
}

///|
test "invalid snapshot reports hard failures" {
  let snapshot = @reviewproof.ProjectSnapshot(
    name="BrokenPackage",
    moon_mod=(
      #|name = "broken"
      #|version = "draft"
      #|readme = "README.mbt.md"
      #|repository = ""
      #|license = "Unknown"
      #|description = ""
      #|
    ),
    readme="",
    ci_workflow="",
    license_text="",
    tests=[],
    examples=[],
    commands=["moon check"],
    repository_public=false,
    mooncakes_published=false,
  )
  let report = @reviewproof.audit(snapshot)
  @test.assert_eq(report.verdict, "needs-work")
  assert_true(report.score < 50)
  assert_true(report.metrics.fail_count >= 8)
}

///|
test "partial snapshot is almost ready but not publishable" {
  let base = @reviewproof.example_snapshot()
  let snapshot = @reviewproof.ProjectSnapshot(
    name=base.name,
    moon_mod=base.moon_mod,
    readme=base.readme,
    ci_workflow=base.ci_workflow,
    license_text=base.license_text,
    examples=base.examples,
    tests=base.tests,
    commands=base.commands,
    changelog=base.changelog,
    design_notes=base.design_notes,
    issue_notes=base.issue_notes,
    commit_count=5,
    repository_public=true,
    mooncakes_published=false,
    mooncakes_owner="WB-ai-nb",
    mooncakes_package="reviewproof-kit",
  )
  let report = @reviewproof.audit(snapshot)
  @test.assert_eq(report.verdict, "almost-ready")
  @test.assert_eq(report.metrics.fail_count, 1)
  assert_true(report.score >= 75)
}

///|
test "manifest parser exposes Mooncakes identity" {
  let manifest_text =
    #|name = "WB-ai-nb/reviewproof-kit"
    #|version = "0.1.0"
    #|readme = "README.md"
    #|repository = "https://github.com/WB-ai-nb/harborcheck.git"
    #|license = "MIT"
    #|description = "MoonBit-native README example verifier"
    #|
  let manifest = @reviewproof.parse_manifest(manifest_text)
  @test.assert_eq(manifest.owner, "WB-ai-nb")
  @test.assert_eq(manifest.package_name, "reviewproof-kit")
  @test.assert_eq(manifest.has_semver, true)
  @test.assert_eq(manifest.has_valid_name, true)
}

///|
test "markdown export includes score and actionable findings" {
  let report = @reviewproof.audit(@reviewproof.example_snapshot())
  let markdown = report.to_markdown()
  assert_true(markdown.contains("# ReviewProof Audit"))
  assert_true(markdown.contains("- Score: 100/100"))
  assert_true(markdown.contains("moon.mod.name"))
  assert_true(markdown.contains("ci.test"))
}

///|
test "json export is compact and machine readable" {
  let report = @reviewproof.audit(@reviewproof.example_snapshot())
  let json = report.to_json()
  assert_true(json.has_prefix("{"))
  assert_true(json.has_suffix("}"))
  assert_true(json.contains("\"score\":100"))
  assert_true(json.contains("\"verdict\":\"ready\""))
  assert_true(json.contains("\"findings\""))
}

///|
test "top level helpers delegate to audit report exporters" {
  let snapshot = @reviewproof.example_snapshot()
  assert_true(
    @reviewproof.audit_markdown(snapshot).contains("ReviewProof Audit"),
  )
  assert_true(
    @reviewproof.audit_json(snapshot).contains("\"project\":\"ReviewProof\""),
  )
}

///|
test "repair checklist is empty for ready snapshot" {
  let report = @reviewproof.audit(@reviewproof.example_snapshot())
  @test.assert_eq(report.has_blockers(), false)
  @test.assert_eq(report.repair_steps().length(), 0)
  assert_true(report.to_release_checklist().contains("All checks pass"))
}

///|
test "repair checklist lists blocking actions for broken snapshot" {
  let snapshot = @reviewproof.ProjectSnapshot(
    name="BrokenPackage",
    moon_mod="",
    readme="",
    ci_workflow="",
    license_text="",
    repository_public=false,
    mooncakes_published=false,
  )
  let report = @reviewproof.audit(snapshot)
  @test.assert_eq(report.has_blockers(), true)
  assert_true(report.repair_steps().length() >= 8)
  assert_true(@reviewproof.release_checklist(snapshot).contains("[blocking]"))
}

///|
test "rule catalog exposes every audit rule" {
  @test.assert_eq(@reviewproof.catalog_size(), 36)
  let readme_rules = @reviewproof.rules_for_kind(@reviewproof.Readme)
  assert_true(readme_rules.length() >= 8)
  let doc_rules = @reviewproof.rules_for_kind(@reviewproof.DocProof)
  @test.assert_eq(doc_rules.length(), 2)
  debug_inspect(
    @reviewproof.find_rule("ci.test").map(rule => rule.title),
    content="Some(\"Runs moon test\")",
  )
  assert_true(@reviewproof.rules_markdown().contains("moon.mod.name"))
}

///|
test "snapshot bundle parser builds an auditable snapshot" {
  let bundle =
    #|--- file: moon.mod
    #|name = "WB-ai-nb/reviewproof-kit"
    #|version = "0.1.0"
    #|readme = "README.md"
    #|repository = "https://github.com/WB-ai-nb/harborcheck.git"
    #|license = "MIT"
    #|description = "MoonBit-native README example verifier and provenance proof toolkit"
    #|--- file: README.md
    #|# ReviewProof
    #|解决 MoonBit package release review problem.
    #|安装 moon add WB-ai-nb/reviewproof-kit.
    #|使用 moon run examples/basic.
    #|API audit.
    #|支持范围 package audit.
    #|暂不支持 publishing.
    #|moon check
    #|moon build
    #|moon test
    #|MIT License third-party none.
    #|--- file: .github/workflows/ci.yml
    #|curl -fsSL https://cli.moonbitlang.com/install/unix.sh | bash
    #|moon check
    #|moon build
    #|moon test
    #|moon run examples/basic
    #|--- file: LICENSE
    #|MIT License
    #|--- file: harborcheck_test.mbt
    #|valid invalid boundary markdown json
    #|--- file: examples/basic/main.mbt
    #|fn main { println("ok") }
    #|--- file: CHANGELOG.md
    #|0.1.0
    #|--- file: docs/design.md
    #|Design boundary.
    #|--- file: docs/issues.md
    #|Issue record.
    #|
  let snapshot = @reviewproof.snapshot_from_bundle(
    bundle,
    project_name="ReviewProof",
    commit_count=6,
    repository_public=true,
    mooncakes_published=true,
  )
  let report = @reviewproof.audit(snapshot)
  @test.assert_eq(report.verdict, "ready")
  @test.assert_eq(report.metrics.example_count, 1)
  assert_true(report.metrics.command_count >= 4)
}

///|
test "doc proof extracts runnable MoonBit README snippets" {
  let markdown =
    #|# Usage
    #|
    #|```moonbit
    #|fn main {
    #|  println("verified")
    #|}
    #|```
    #|
    #|```bash
    #|moon run examples/basic
    #|```
    #|
  let report = @reviewproof.doc_proof(markdown, [
    @reviewproof.SourceEvidence(
      name="ReviewProof source",
      kind=@reviewproof.OwnedCode,
      license="MIT",
      note="Original MoonBit implementation by 武步",
    ),
  ])
  @test.assert_eq(report.verdict, "ready")
  @test.assert_eq(report.snippet_count, 2)
  @test.assert_eq(report.runnable_snippet_count, 1)
  assert_true(report.to_markdown().contains("ReviewProof Doc Proof"))
}

///|
test "doc proof flags unknown external provenance" {
  let markdown =
    #|```moonbit
    #|test { inspect(1, content="1") }
    #|```
    #|
  let report = @reviewproof.doc_proof(markdown, [
    @reviewproof.SourceEvidence(
      name="fixture",
      kind=@reviewproof.Dataset,
      license="",
      source_url="",
      note="missing provenance",
    ),
  ])
  @test.assert_eq(report.verdict, "needs-source-proof")
  @test.assert_eq(report.unclear_source_count, 1)
  @test.assert_eq(report.license_issue_count, 1)
}

///|
test "identity proof confirms one applicant across submission and package" {
  let identity = @reviewproof.SubmissionIdentity(
    applicant_name="武步",
    phone="19733880451",
    email="wubu1234@qq.com",
    github_owner="WB-ai-nb",
    repository_name="harborcheck",
    mooncakes_owner="WB-ai-nb",
    package_name="reviewproof-kit",
  )
  let submission =
    #|武步
    #|19733880451
    #|wubu1234@qq.com
    #|https://github.com/WB-ai-nb/harborcheck
    #|WB-ai-nb/reviewproof-kit
    #|
  let report = @reviewproof.acceptance_identity_report(
    identity,
    @reviewproof.example_snapshot(),
    submission,
    git_user_name="WB-ai-nb",
    git_user_email="wubu1234@qq.com",
    git_remote="https://github.com/WB-ai-nb/harborcheck.git",
  )
  @test.assert_eq(report.verdict, "consistent")
  @test.assert_eq(report.score, 100)
  @test.assert_eq(report.has_mismatch(), false)
  assert_true(report.to_markdown().contains("ReviewProof Identity Proof"))
  assert_true(report.to_json().contains("\"verdict\":\"consistent\""))
}

///|
test "identity proof catches mixed owner evidence" {
  let identity = @reviewproof.SubmissionIdentity(
    applicant_name="武步",
    phone="19733880451",
    email="wubu1234@qq.com",
    github_owner="WB-ai-nb",
    repository_name="harborcheck",
    mooncakes_owner="WB-ai-nb",
    package_name="reviewproof-kit",
  )
  let report = @reviewproof.acceptance_identity_report(
    identity,
    @reviewproof.example_snapshot(),
    "武步 wubu1234@qq.com",
    git_user_name="OtherUser",
    git_user_email="other@example.invalid",
    git_remote="https://github.com/OtherUser/harborcheck.git",
  )
  @test.assert_eq(report.verdict, "identity-mismatch")
  @test.assert_eq(report.has_mismatch(), true)
  assert_true(report.score < 80)
  assert_true(report.to_markdown().contains("git.user.name"))
}

///|
test "review feedback requires explicit prior work disclosure" {
  let feedback = @reviewproof.ReviewFeedback(
    project_title="ReviewProof",
    applicant_package="WB-ai-nb/reviewproof-kit",
    repository="https://github.com/WB-ai-nb/harborcheck",
    notice="项目与已有 Mooncakes 项目高度重叠，申报书未说明扩展关系。",
    prior_work=[],
    relation_statement="",
    extension_evidence=[],
    resubmit_deadline="2026-08-24",
  )
  let response = @reviewproof.review_feedback_response(feedback)
  @test.assert_eq(response.verdict, "needs-remediation")
  @test.assert_eq(response.ready_to_resubmit, false)
  assert_true(response.score < 60)
  assert_true(response.to_markdown(feedback).contains("prior-work.missing"))
}

///|
test "review feedback accepts implemented differentiation matrix" {
  let feedback = @reviewproof.example_review_feedback()
  let response = @reviewproof.review_feedback_response(feedback)
  @test.assert_eq(response.verdict, "resubmit-ready")
  @test.assert_eq(response.ready_to_resubmit, true)
  @test.assert_eq(response.implemented_extension_count, 6)
  let markdown = response.to_markdown(feedback)
  assert_true(markdown.contains("# ReviewProof Resubmission Brief"))
  assert_true(markdown.contains("EJJ-ai-nb/harborcheck"))
  assert_true(markdown.contains("Extension Evidence"))
}

///|
test "resubmission dossier is ready for implemented correction evidence" {
  let profile = @reviewproof.example_dossier_profile()
  let report = @reviewproof.resubmission_dossier(profile)
  @test.assert_eq(report.verdict, "dossier-ready")
  @test.assert_eq(report.ready, true)
  @test.assert_eq(report.score, 100)
  @test.assert_eq(report.missing_required_count, 0)
  @test.assert_eq(report.unresolved_risk_count, 0)
  assert_true(
    @reviewproof.dossier_summary_line(report).contains("dossier=dossier-ready"),
  )
  let markdown = @reviewproof.resubmission_dossier_markdown(profile)
  assert_true(markdown.contains("# ReviewProof Dossier"))
  assert_true(markdown.contains("武步"))
  assert_true(markdown.contains("Evidence Matrix"))
}

///|
test "resubmission dossier fails when required evidence is incomplete" {
  let profile = @reviewproof.DossierProfile(
    applicant="武步",
    contact="19733880451 / wubu1234@qq.com",
    project_title="ReviewProof",
    package_name="WB-ai-nb/reviewproof-kit",
    repository="https://github.com/WB-ai-nb/harborcheck",
    deadline="2026-08-24",
    review_notice="Overlap feedback requires a correction dossier.",
    relation_statement="EJJ-ai-nb/harborcheck is related prior work; ReviewProof adds the resubmission dossier workflow.",
    evidence=[
      @reviewproof.DossierEvidence(
        id="prior-work",
        title="Related prior work disclosure",
        proof_path="README.md",
        required=true,
        complete=true,
      ),
      @reviewproof.DossierEvidence(
        id="dossier-output",
        title="Generated dossier output",
        proof_path="docs/review-response.md",
        required=true,
        complete=false,
      ),
    ],
    timeline=[
      @reviewproof.DossierTimelineEvent(
        date="2026-08-20",
        actor="review committee",
        action="Overlap feedback issued.",
        evidence_id="prior-work",
      ),
      @reviewproof.DossierTimelineEvent(
        date="2026-08-20",
        actor="applicant",
        action="Correction evidence collected.",
        evidence_id="dossier-output",
      ),
      @reviewproof.DossierTimelineEvent(
        date="2026-08-20",
        actor="applicant",
        action="Resubmission package prepared.",
        evidence_id="dossier-output",
      ),
    ],
    risks=[
      @reviewproof.DossierRisk(
        id="overlap",
        title="Overlap relation is documented",
        level="high",
        mitigation="Disclose related prior work.",
        resolved=true,
      ),
    ],
  )
  let report = @reviewproof.resubmission_dossier(profile)
  @test.assert_eq(report.verdict, "needs-dossier-work")
  @test.assert_eq(report.ready, false)
  @test.assert_eq(report.missing_required_count, 1)
  assert_true(report.score < 90)
}

///|
test "resubmission dossier fails when high risk remains open" {
  let profile = @reviewproof.DossierProfile(
    applicant="武步",
    contact="19733880451 / wubu1234@qq.com",
    project_title="ReviewProof",
    package_name="WB-ai-nb/reviewproof-kit",
    repository="https://github.com/WB-ai-nb/harborcheck",
    deadline="2026-08-24",
    review_notice="Overlap feedback requires a correction dossier.",
    relation_statement="EJJ-ai-nb/harborcheck is related prior work; ReviewProof adds the resubmission dossier workflow.",
    evidence=[
      @reviewproof.DossierEvidence(
        id="prior-work",
        title="Related prior work disclosure",
        proof_path="README.md",
        required=true,
        complete=true,
      ),
      @reviewproof.DossierEvidence(
        id="relation",
        title="Extension relation statement",
        proof_path="SUBMISSION.md",
        required=true,
        complete=true,
      ),
      @reviewproof.DossierEvidence(
        id="dossier-output",
        title="Generated dossier output",
        proof_path="docs/review-response.md",
        required=true,
        complete=true,
      ),
      @reviewproof.DossierEvidence(
        id="tests",
        title="Dossier tests",
        proof_path="harborcheck_test.mbt",
        required=true,
        complete=true,
      ),
      @reviewproof.DossierEvidence(
        id="package",
        title="Mooncakes package evidence",
        proof_path="moon.mod",
        required=true,
        complete=true,
      ),
    ],
    timeline=[
      @reviewproof.DossierTimelineEvent(
        date="2026-08-20",
        actor="review committee",
        action="Overlap feedback issued.",
        evidence_id="prior-work",
      ),
      @reviewproof.DossierTimelineEvent(
        date="2026-08-20",
        actor="applicant",
        action="Correction evidence collected.",
        evidence_id="relation",
      ),
      @reviewproof.DossierTimelineEvent(
        date="2026-08-20",
        actor="applicant",
        action="Resubmission package prepared.",
        evidence_id="dossier-output",
      ),
    ],
    risks=[
      @reviewproof.DossierRisk(
        id="overlap",
        title="High overlap risk remains unresolved",
        level="high",
        mitigation="Add explicit relation explanation before resubmission.",
        resolved=false,
      ),
    ],
  )
  let report = @reviewproof.resubmission_dossier(profile)
  @test.assert_eq(report.verdict, "needs-dossier-work")
  @test.assert_eq(report.ready, false)
  @test.assert_eq(report.unresolved_risk_count, 1)
  assert_true(report.score < 90)
}

///|
test "dossier markdown tables expose evidence risk and timeline ids" {
  let profile = @reviewproof.example_dossier_profile()
  assert_true(
    @reviewproof.evidence_table_markdown(profile.evidence).contains(
      "`prior-work`",
    ),
  )
  assert_true(
    @reviewproof.risk_register_markdown(profile.risks).contains("`overlap`"),
  )
  assert_true(
    @reviewproof.timeline_markdown(profile.timeline).contains(
      "review committee",
    ),
  )
}

///|
test "non duplication boundary matrix marks corrected project distinct" {
  let matrix = @reviewproof.example_boundary_matrix()
  let report = @reviewproof.boundary_matrix_report(matrix)
  @test.assert_eq(report.verdict, "distinct")
  @test.assert_eq(report.duplicate_risk, "low")
  @test.assert_eq(report.new_contribution_count, 4)
  @test.assert_eq(report.incomplete_new_count, 0)
  let summary = @reviewproof.boundary_summary_line(report)
  assert_true(summary.contains("boundary=distinct"))
  let markdown = @reviewproof.boundary_matrix_markdown(matrix)
  assert_true(markdown.contains("Non-Duplication Boundary"))
  assert_true(markdown.contains("repository path remains harborcheck"))
  assert_true(markdown.contains("new-contribution"))
}

///|
test "non duplication boundary matrix rejects unsupported new claims" {
  let matrix = @reviewproof.BoundaryMatrix(
    project_title="ReviewProof",
    package_name="WB-ai-nb/reviewproof-kit",
    repository="https://github.com/WB-ai-nb/harborcheck",
    related_prior_work="EJJ-ai-nb/harborcheck was named as related prior work.",
    repository_name_note="Repository name is retained for contest traceability.",
    items=[
      @reviewproof.BoundaryItem(
        id="generic-checklist",
        claim="Generic README and release checklist",
        role=@reviewproof.AuxiliaryCompatibility,
        related_package="EJJ-ai-nb/harborcheck",
        implementation="audit",
        proof="README.md",
      ),
      @reviewproof.BoundaryItem(
        id="new-claim-without-proof",
        claim="A new resubmission helper",
        role=@reviewproof.NewContribution,
        implementation="",
        proof="",
      ),
    ],
  )
  let report = @reviewproof.boundary_matrix_report(matrix)
  @test.assert_eq(report.verdict, "boundary-risk")
  @test.assert_eq(report.duplicate_risk, "high")
  @test.assert_eq(report.incomplete_new_count, 1)
  assert_true(report.score < 90)
}
