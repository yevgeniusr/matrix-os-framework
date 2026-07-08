# AgentOS

AgentOS is the execution layer for expert agents, delegated sub-agents, and tool-using workers.

## Purpose

AgentOS defines how agents receive work, act through tools, persist artifacts, and report outcomes to higher layers.

## Owns

- Agent roles and responsibilities.
- Delegation rules between experts and sub-agents.
- Tool access policies.
- Work execution loops.
- Reflection and self-improvement routines.

## Does Not Own

- Life goals.
- Domain scoring formulas.
- Startup strategy.
- Society-level consent or contracts.

## Required Interface

Every agent should expose:

- `id` - stable agent identifier.
- `role` - role name such as CEO, CTO, CMO, researcher, reviewer, or builder.
- `scope` - domains, projects, or societies where the agent may act.
- `authority` - actions allowed without human or higher-layer approval.
- `tools` - available tool categories.
- `memoryPolicy` - what the agent may read, write, or summarize.
- `report()` - current status, outputs, blockers, and next action.

## Core Loop

```text
Listen -> Decide -> Delegate or Execute -> Validate -> Persist -> Report -> Reflect
```

Expert agents should prefer delegation when operating inside StartupOS or LifeOS. Their durable value is orchestration, evaluation, and self-improvement, not direct task hoarding.
