# Requirements and design

## Requirements and task acceptance

1. Identify the actor, tenant and role, workflow trigger, business outcome, invariants, and scope boundaries. Use repository and user evidence to distinguish confirmed requirements from assumptions and open decisions.
2. Give each requirement a stable ID and an observable acceptance criterion. Specify the initial state, action, expected result, and verification method. Cover applicable rejection paths and offline or reconnect behavior. Use numeric thresholds only when they come from an agreed requirement or baseline.
3. Link each criterion to its planned test or inspection and expected evidence. For tenant isolation, an example criterion is that a user from tenant B who submits a request for tenant A's record receives the documented denial response, and an integration test confirms the record stays unchanged.

## Architecture documentation and ADRs

1. Update the canonical architecture description for the affected flows. Show the system context, module responsibilities, exposed contracts and events, allowed dependencies, and data ownership. Mark trust boundaries and trace identity, tenant membership, and data through the API, MySQL, device SQLite, and sync where applicable. Label current and proposed states.
2. Preserve the modular monolith. Define explicit module APIs, keep persistence ownership within its module, and identify how Spring Modulith can verify allowed dependencies and absence of cycles. For offline-first flows, document local reads and writes, queued work, synchronization, conflict policy, and recovery after interruptions.
3. Write or update an ADR for a consequential decision. Record ID, status, context and constraints, considered options and tradeoffs, decision, consequences, and verification. Link the requirement and affected architecture. Record approval where required by the skill and supersede earlier decisions with links that preserve the history.

## Security by Design and threat modeling

1. For changes that affect identity, tenant data, privileged actions, sync, secrets, or a trust boundary, sketch the affected data flow and list assets, actors, entry points, and trust boundaries. Use STRIDE where it helps identify abuse cases. Record each relevant threat, impact, likelihood with rationale, mitigation, owner, verification, and residual risk. Map applicable controls to identified OWASP ASVS or MASVS requirements and record the edition used.
2. Define server-side tenant context from authenticated identity and verified membership. Enforce authorization and tenant scoping at data access, including bulk actions, background jobs, caches, and sync where applicable. Apply least privilege to user roles, service identities, database accounts, and CI permissions. Keep secrets and tenant data out of review evidence.
3. Specify what happens when a signed-in user switches tenants, signs out, or reconnects after access is revoked. Cover local data partitioning and retention, server-side reauthorization of sync, replay and duplicate handling, and conflict resolution. Link controls to acceptance evidence and route critical decisions for human approval.

## Implementation planning

Break the work into ordered, independently verifiable increments. For each, list affected modules or artifacts, prerequisite decisions, criterion IDs, and verification entry points. For schema, contract, or sync changes, include compatibility with deployed clients and existing data, rollout order, and recovery or rollback. Record what must be decided before work can start and identify any increments that can proceed independently.
