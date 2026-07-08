# DomainOS

DomainOS is the generic subsystem pattern for managing one domain of life.

## Purpose

DomainOS lets independent systems such as HealthOS, AssetOS, SocOS, CharacterOS, and StartupOS plug into LifeOS without sharing the same worldview or scoring formula.

## Required LifeOS Interface

Every domain must expose:

- current state
- monthly score
- active quests
- open risks
- evidence artifacts
- review result
- proposed next actions

## Domain Autonomy

The domain owns:

- its philosophy
- score formula
- rituals
- data sources
- artifacts
- experts and tools

LifeOS owns only the contract required to compare, review, and coordinate domains.

## Examples

- HealthOS can score vitality using sleep, training, biomarkers, nutrition, and subjective energy.
- AssetOS can score financial resilience using liquidity, cashflow, risk, and asset quality.
- SocOS can score relationships using depth, maintenance, expansion, and unresolved tensions.
- CharacterOS can score alignment between declared identity and observed behavior.
- StartupOS can score active businesses using revenue, validation, velocity, and risk.
