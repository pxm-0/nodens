---
title: WorkGraph
subtitle: A coding task run as a graph, gated by real checks.
status: active
phase: v0.5
year: 2026–
stageLabel: Active / v0.5
recordState: maintenance
summary: Claude Code plugin that runs a coding task as a graph, on the cheapest model proven in that repository, and learns weighted rules per repo.
problem: An agent reporting that its checks passed is not the same as the checks passing.
stack:
  - Claude Code plugin
  - Agent tooling
  - Validation
links:
  - kind: source
    href: https://github.com/pxm-0/workgraph
---

WorkGraph lets exit codes, not agents, decide whether a unit of work is done.
