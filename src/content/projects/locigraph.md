---
title: LociGraph
subtitle: A concept-centric personal knowledge system.
status: active
phase: Phase IV / VI
year: 2025–
stageLabel: Active / Phase IV
featureRank: 1
recordState: maintenance
summary: Concept-centric memory architecture for evidence-bound claims, contradictions, revisions, and spatial retrieval.
problem: Note systems preserve where a thought was stored and lose what the thought later became.
caveat: Core development is active. It runs as a single-user stack; public access and production hardening are not complete.
stack:
  - TypeScript
  - Python
  - PostgreSQL
  - Docker
links:
  - kind: source
    href: https://github.com/pxm-0/LociGraph-Rebuild
---

Locigraph begins from a dissatisfaction with note systems that preserve where a thought was stored while losing what the thought later became.

Its working model separates observations, claims, concepts, revisions, contradictions, and tasks. The objective is not merely storage. It is to preserve the movement of understanding over time and make that movement navigable.

## Current phase

Phase IV focuses on the planetary retrieval layer and the systems required to move between concepts rather than files.

The planetarium is built and now refreshes itself when its projection goes stale. This should not be mistaken for production readiness: operational hardening and reliable public access remain later work.

## Intended shape

- concept-centric retrieval
- explicit claim revision
- contradiction tracking
- method-of-loci spatial navigation
- custodial and librarian agents with reviewable authority
- private-first deployment
