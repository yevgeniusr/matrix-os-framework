# MatrixOS Framework And Usage Repos Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Make `matrix-os-framework` open-source-ready and create a separate real-world usage repo that demonstrates how the framework maps onto an actual life and startup portfolio.

**Architecture:** Keep the reusable framework repo generic and values-agnostic. Put all personal state, concrete scores, projects, and operating examples in a sibling `yev-matrix-os` repo that references the framework but does not modify its contracts.

**Tech Stack:** Markdown, JSON Schema, shell verification, local Git repositories.

## Global Constraints

- Do not put secrets, `.env` values, API keys, tokens, or private credentials in either repo.
- Keep `matrix-os-framework` reusable and not Yev-specific.
- Keep `yev-matrix-os` concrete enough to explain real usage while avoiding sensitive raw secrets.
- Initialize local Git repos only; do not create GitHub remotes unless explicitly requested later.
- Use ASCII text and kebab-case file names.

---

## File Structure

- Modify `matrix-os-framework/README.md`: rename public framing to MatrixOS and clarify repo/usage split.
- Create `matrix-os-framework/LICENSE`: MIT license.
- Create `matrix-os-framework/.gitignore`: ignore Obsidian workspace churn and local artifacts.
- Create `matrix-os-framework/examples/README.md`: explain that examples belong in separate usage repos.
- Create `yev-matrix-os/README.md`: concrete implementation overview.
- Create `yev-matrix-os/AGENTS.md`: agent instructions for using the personal repo.
- Create `yev-matrix-os/framework.lock.md`: points to sibling framework path and expected interface version.
- Create `yev-matrix-os/life-os/dashboard/2026-07.md`: concrete LifeOS dashboard.
- Create `yev-matrix-os/life-os/reviews/2026-07-monthly-review.md`: concrete review example.
- Create `yev-matrix-os/domain-os/health-os/index.md`: HealthOS implementation.
- Create `yev-matrix-os/domain-os/asset-os/index.md`: AssetOS implementation.
- Create `yev-matrix-os/domain-os/soc-os/index.md`: SocOS implementation.
- Create `yev-matrix-os/domain-os/character-os/index.md`: CharacterOS implementation.
- Create `yev-matrix-os/startup-os/portfolio.md`: active startup portfolio map.
- Create `yev-matrix-os/startup-os/startups/dndate/index.md`: concrete DnDate mapping.
- Create `yev-matrix-os/startup-os/startups/self-degree/index.md`: concrete Self-Degree mapping.
- Create `yev-matrix-os/civ-os/societies/yev-inner-council.md`: agent society example.
- Create `yev-matrix-os/cosmos-os/worlds/startup-factory-world.md`: world-level example.
- Create `yev-matrix-os/scripts/verify-usage.sh`: verifies required example files.
- Create `yev-matrix-os/.gitignore`: ignore secrets and local app state.

## Tasks

### Task 1: Make Framework Repo Open-Source-Ready

- [ ] Update framework README to describe MatrixOS as reusable framework.
- [ ] Add MIT license.
- [ ] Add `.gitignore`.
- [ ] Add `examples/README.md`.
- [ ] Run framework verifier.

### Task 2: Create Real-World Usage Repo

- [ ] Create `yev-matrix-os` directory tree.
- [ ] Add usage README, AGENTS instructions, and framework lock.
- [ ] Add LifeOS dashboard and monthly review.
- [ ] Add HealthOS, AssetOS, SocOS, and CharacterOS implementations.
- [ ] Add StartupOS portfolio plus DnDate and Self-Degree examples.
- [ ] Add CivOS inner council and CosmosOS startup factory world.
- [ ] Add usage verifier.

### Task 3: Initialize Local Git Repos And Verify

- [ ] Initialize Git in `matrix-os-framework` if missing.
- [ ] Initialize Git in `yev-matrix-os` if missing.
- [ ] Run `matrix-os-framework/scripts/verify-structure.sh`.
- [ ] Run `yev-matrix-os/scripts/verify-usage.sh`.
- [ ] Show both repo statuses.

## Self-Review

- The framework repo remains generic.
- The usage repo carries concrete personal examples.
- The example demonstrates every major layer: LifeOS, DomainOS, StartupOS, CivOS, CosmosOS.
- The framework can be open-sourced without exposing the concrete usage repo.
- Verification commands exist for both repos.
