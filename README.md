# MatrixOS Framework

MatrixOS is a reusable framework for building layered operating systems for agents, lives, startups, societies, and simulated worlds.

The stack is:

1. AgentOS - worker and expert agents.
2. StartupOS - active businesses and startup experiments.
3. DomainOS - independent life subsystems such as health, assets, relationships, and character.
4. LifeOS - one person's life kernel, dashboard, quests, reviews, and interfaces.
5. CivOS - societies of agents and represented humans.
6. CosmosOS - many societies, worlds, simulations, forks, merges, and value systems.

LifeOS defines interfaces, not values. A monk, founder, artist, investor, or athlete can implement different domain formulas while exposing the same score, quest, review, and proposal contracts.

## Repository Split

This repo is the open-source framework. It defines contracts, schemas, templates, and generic operating rules.

Concrete usage belongs in a separate repo, for example:

```text
matrix-os-framework/   # reusable public framework
yev-matrix-os/         # private or public implementation for one real life
```

The usage repo may reference this framework as a Git submodule, package, copied template, or documented dependency. It should not be required for this framework to remain useful.

## Design Rule

The higher layer governs interoperability. The lower layer owns implementation.

## Navigation

- `frameworks/agent-os/` - agent role and execution layer
- `frameworks/startup-os/` - business operating layer
- `frameworks/domain-os/` - reusable subsystem interface
- `frameworks/life-os/` - individual life kernel
- `frameworks/civ-os/` - multi-agent society layer
- `frameworks/cosmos-os/` - multi-world evolution layer
- `schemas/` - machine-readable contracts
- `templates/` - copyable starting points
- `wiki/` - canonical synthesis pages

## Open Source Boundary

Safe to open-source:

- interfaces
- schemas
- generic templates
- examples with fictional or consented data
- operating rules

Keep out of this repo:

- personal scores
- private memories
- secrets
- relationship details
- financial details
- live business credentials
