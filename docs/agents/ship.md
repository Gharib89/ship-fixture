# Ship profile

Schema: 5

Every repo-specific fact `/ship` needs, one section per axis. This repo is the fixture for Ship's scripted live run in Gharib89/skills, so the profile is the smallest one that reaches the merge gate: no reviewer, no CI leg, no merge opt-in.

## Host

Host: github

## Worktree

Carry: None.
Bootstrap: None.

## Local gate

Location: scripts/local-gate.sh
Small node: the name of one `check` in `test.sh`, e.g. `add 2 3`; a docs-class change gives the changed document's path, e.g. `README.md`
Tripwires: None.

## CI

Legs: None.
No-checks legal: yes, this repo has no PR workflow and so reports no checks, ever
Push policy: Default.

## Reviewers

Self-review cap: 1

None.

## Coding standards

docs/coding-standards.md

## Verification

### ui-screenshot

Proves: the calculator page in `ui/` shows the change.
Applies when: the change touches `calc.sh` or `ui/`, whose results the page in `ui/index.html` shows.
Run: `[ -z "${SHIP_SCREENSHOTS_DIR:-}" ] || cp ui/shot.png "$SHIP_SCREENSHOTS_DIR/calculator.png"`
Needs: nothing beyond the checkout.
Without it: blocked
Also proven by CI: None.
Claims to probe: None.
Screenshots: The calculator page.

## Versioning and changelog

Tooling: none
Reads: None.
In-PR requirement: None.
Subject constraints: conventional-commit prefix, e.g. `feat:` or `fix:`

## PR

Template: .github/pull_request_template.md

## Public surface

Default.

## Triage

File as an issue labelled `needs-triage`.

## Docs sync

Targets: README.md
Agent-facing: CLAUDE.md, docs/agents/

## Current docs

Sources: context7
Pinned: None.

## Cloud lane

PR cap: 3
Bootstrap: None.
