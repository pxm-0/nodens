---
title: Argus
subtitle: A private control plane for owned systems.
status: active
phase: Running production
year: 2026–
stageLabel: Active / In production
featureRank: 2
recordState: maintenance
summary: Private, Git-tracked control plane for workload inventory, trust boundaries, guarded operations, staged deploys, and health across Oreo Cloud. It deploys this site.
problem: "Owned systems are hard to read: what runs, where it runs, and which boundaries govern it."
caveat: The public portfolio describes the architecture; operational surfaces remain private by design.
stack:
  - Python
  - Docker
  - GitHub Actions
  - Cloudflare Tunnel
  - Observability
links:
  - kind: portfolio
    href: https://pxm-0.github.io/argus/
  - kind: source
    href: https://github.com/pxm-0/argus
---

Argus is the control plane for understanding what runs, where it runs, and which boundaries govern it.
