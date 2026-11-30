# Verification and delivery

## Automated testing

Choose the narrowest existing test layer that can prove each criterion. Inspect the actual scripts and CI workflow for commands, prerequisites, and working directories before running or documenting them. Use controlled test data and authorized disposable infrastructure.

| Change | Evidence to collect when applicable |
| --- | --- |
| Domain rules or module interactions | Targeted Maven unit or integration results and Spring Modulith verification of module dependencies. |
| Spring Security, tenant-scoped data, or API | Integration results with at least two tenants and distinct roles. Exercise authorized access and denied cross-tenant reads and writes, then check resulting data state. |
| Flyway, MySQL, or Drift schema | Migration from a supported earlier schema with representative existing data, plus clean installation. Verify preservation and run the recovery check specified by the plan. Use the repository's Docker or Testcontainers setup for MySQL when available. |
| Flutter, Dart, or offline sync | Applicable static analysis and unit, widget, or integration results. Exercise offline writes, restart, reconnect, retry or replay, and conflict outcomes. Check for tenant leaks on account or tenant switches. |
| Docker or GitHub Actions | Validate the affected configuration and observe the relevant build or job result. Review CI permissions and check for secret exposure. |

## Review and quality gates

1. Review the actual diff against requirements, applicable guidance, and approved ADRs. Check normal entry points, authorization and tenant boundaries, persisted data, and failure and retry paths. Report findings in severity order with the affected file or artifact, observable impact, and a verification or fix direction.
2. Derive the gate list from repository policy, affected surfaces, and acceptance criteria. Assign each gate a command or inspection, a pass condition, and a required or advisory status. Use existing CI checks where possible. Document an authorized exception with approver, rationale, scope, and follow-up.
3. Record the outcome of each gate against the reviewed revision or working-tree snapshot. Use passed, failed, blocked, or not applicable, with a rationale for omissions. A required gate without a pass or authorized exception blocks acceptance. When a check cannot run, record the missing prerequisite and any narrower evidence actually obtained.

## Track progress and verify the result

- Update the task record after each meaningful increment. Link the affected criterion IDs and mark the increment as planned, in progress, blocked, ready for review, or verified. Assign an owner to each blocker.
- Exercise the affected behavior through its normal entry point when available. For each acceptance criterion, record its expected and observed result, the command or inspection, environment or revision needed to reproduce it, and a link or concise excerpt of the evidence. Recheck evidence after changes that invalidate it.
- Before marking the result verified, account for every criterion, required gate, and approval. Record residual risks and follow-up owners. Preserve the distinction between what inspection supports and what execution proved.
