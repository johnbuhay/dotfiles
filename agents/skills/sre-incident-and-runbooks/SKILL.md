---
name: sre-incident-and-runbooks
description: Structure live incident updates, Confluence operational runbooks, and blameless postmortems with concrete diagnostic commands.
---

# SRE Incident Response & Runbooks

## Live Slack Status Update Format
* **Status:** `[INVESTIGATING | IDENTIFIED | MONITORING | RESOLVED]`
* **Impact:** User-facing symptoms, affected services, and blast radius.
* **Current Action:** Exact mitigation underway and next update ETA (15–30 min cadence).

## Runbook Requirements
* Every alert runbook must include: **Symptoms**, **Blast Radius**, **Triage Commands** (copy-pasteable `kubectl` / PromQL queries), **Mitigation / Rollback Steps**, and **Escalation Path**.

## Blameless Postmortem Structure
1. **Executive Summary & Severity**
2. **Customer Impact & SLO Error-Budget Burn**
3. **Timeline (UTC)**
4. **Root Cause & Contributing Factors (5 Whys)**
5. **What Went Well / What Went Poorly**
6. **Tracked Remediation Action Items** (linked to JIRA tickets with owners and due dates)
