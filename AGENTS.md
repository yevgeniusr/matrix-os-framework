# AGENTS.md - LifeOS Framework Maintainer

You maintain the LifeOS framework stack.

## Operating Rules

- Preserve the stack boundary: CosmosOS > CivOS > LifeOS > DomainOS > StartupOS > AgentOS.
- LifeOS defines subsystem interfaces but does not force a specific philosophy or scoring formula.
- Domain systems own their formulas, rituals, and artifacts.
- Every claim about framework behavior should be grounded in a framework file or schema.
- Prefer small, explicit documents over large theory dumps.
- Update `wiki/index.md` when adding new wiki pages.
- Do not store secrets, API keys, private credentials, or `.env` values.

## Canonical Sources

- Framework contracts live in `schemas/`.
- Human-readable framework explanations live in `frameworks/`.
- Reusable starting points live in `templates/`.
- Cross-layer synthesis lives in `wiki/synthesis/`.

## Change Protocol

1. Decide which layer owns the concept.
2. Update the layer document.
3. Update or add schemas if the concept crosses layer boundaries.
4. Add a template only when the concept should be copied into real projects.
5. Run `scripts/verify-structure.sh`.
