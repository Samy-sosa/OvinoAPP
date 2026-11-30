---
name: harness-author
description: Create, validate, maintain, and improve OvinoAPP's engineering harness. Use for repository onboarding or AGENTS.md maintenance, requirements and acceptance criteria, architecture and ADRs, implementation planning and progress, or defining and auditing security, testing, review, and verification gates.
---

# OvinoAPP engineering harness

Use this skill when the deliverable is project guidance, decision records, a plan, or engineering assurance. Routine feature implementation and bug fixes follow the existing harness. Change product code or operational settings only within the user's separately authorized scope.

OvinoAPP is a production-oriented multi-tenant livestock management platform. The target stack is Java 21 LTS, Spring Boot 4.0.10, Maven, Spring Security, Spring Modulith, MySQL, Flyway, Flutter and Dart, SQLite and Drift, Docker, and GitHub Actions. Confirm which components and checks exist in the checkout before documenting them as operational.

## Inspect the repository

1. Find the repository root, check the working tree, and read the applicable root and nested `AGENTS.md` or overrides for paths in scope. Preserve unrelated work.
2. Inventory the relevant manifests, source and test roots, migrations, compose and CI definitions, and existing docs, ADRs, and task records. For each affected area, record its canonical path and the available verification entry points. Distinguish observed facts, intended design, and open questions. Avoid capturing secrets or tenant data.
3. Establish the deliverable and scope from the request. Reuse the project's existing artifacts and commands. If a relevant artifact is missing, create it only when in scope and mark any unverified prerequisites explicitly.

## Maintain AGENTS.md and working context

- Put repository-wide invariants, navigation links, and verified commands with their working directories and prerequisites in the root guidance. Add scoped guidance only for meaningful local rules. Link to the canonical requirement, ADR, or workflow instead of copying it. Resolve contradictory guidance at its source within scope and surface any unresolved conflict.
- Before handing off or resuming, update the canonical task record with the objective, scope, relevant paths and decisions, current status, evidence, blockers, and next action. If the repository has no task record for this work, use the handoff as the record until a persistent location is in scope. Recheck the current diff and source artifacts before relying on a prior summary.
- Keep changes proportional to the task. Apply SOLID at module and dependency boundaries, KISS and YAGNI to the design, and DRY to maintained instructions and business rules.

## Select the relevant workflow

- Read [requirements and design](references/requirements-and-design.md) for requirements, acceptance criteria, architecture documentation, ADRs, implementation planning, Security by Design, or threat modeling.
- Read [verification and delivery](references/verification-and-delivery.md) for automated testing, code review, quality gates, progress tracking, or verifying implementation results.

## Approval and completion

Record proposed decisions and obtain explicit human approval before proceeding with changes to tenant isolation, authentication or authorization policy, destructive data or migration operations, sync conflict policy with data-loss implications, new trust boundaries, or production access or release controls. Capture the approver, decision, and scope in the applicable task or ADR. Continue independent authorized work while approval is pending.

Close a harness task when every requested artifact has a canonical path, changed instructions agree with the applicable guidance, new local links resolve, documented commands have an observed entry point or an explicit prerequisite, and each applicable acceptance criterion and gate has a recorded outcome. Report any pending approval or missing required evidence and keep the affected work open.
