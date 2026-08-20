///|
fn main {
  let report = @reviewproof.audit(@reviewproof.example_snapshot())
  let identity = @reviewproof.SubmissionIdentity(
    applicant_name="Project Applicant",
    phone="10000000000",
    email="owner@example.invalid",
    github_owner="WB-ai-nb",
    repository_name="harborcheck",
    mooncakes_owner="WB-ai-nb",
    package_name="reviewproof-kit",
  )
  let identity_report = @reviewproof.acceptance_identity_report(
    identity,
    @reviewproof.example_snapshot(),
    "Project Applicant 10000000000 owner@example.invalid",
    git_user_name="WB-ai-nb",
    git_user_email="owner@example.invalid",
    git_remote="https://github.com/WB-ai-nb/harborcheck.git",
  )
  let markdown =
    #|```moonbit
    #|fn main {
    #|  println("verified")
    #|}
    #|```
    #|
  let proof = @reviewproof.doc_proof(markdown, [
    @reviewproof.SourceEvidence(
      name="ReviewProof source",
      kind=@reviewproof.OwnedCode,
      license="MIT",
      note="Original MoonBit implementation by the project applicant",
    ),
  ])
  let review = @reviewproof.review_feedback_response(
    @reviewproof.example_review_feedback(),
  )
  println(
    "ReviewProof " + report.verdict + " " + report.score.to_string() + "/100",
  )
  println("package=" + report.package_name)
  println("doc-proof=" + proof.verdict)
  println("identity-proof=" + identity_report.verdict)
  println("review-proof=" + review.verdict)
}
