---
title: Argus Serves This Site
description: The control plane stopped being only a plan. The page you are reading went through it.
section: engineering
kind: log
publishedAt: 2026-12-12
tags: [argus, infrastructure, deployment]
relatedProjects: [argus]
---

nodens.dev now runs on hardware I own, deployed through Argus.

A release is an image pinned by digest. It goes to staging first, and only the same digest is promoted to production. Public traffic arrives through an outbound tunnel, so the machine opens no inbound port for it.

The rest of the control plane stays private. Publishing one thing was a reviewed decision, not a default.
