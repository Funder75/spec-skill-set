# Fixture epic

**Kind:** epic

## TL;DR

Minimal epic for child-link fixture coverage.

## Source

> Fixture-only epic; not a product packet.

## Goals

- Keep child link validate green

## Non-goals

- Production skill edits

## Suggested specs

### S1 (active child) — Fixture child

**Slug:** epic-child-active-ok
**Depends on:** Seed prep

- **What:** Child folder for epic-link validate
- **Why:** Cover active or archived epic-child links
- **Includes:** Root, Design, matching Depends on
- **Excludes:** Unrelated production paths

**Outcomes:**

- Child validates against this epic

### S2 (small child) — A child that fits on one page

**Slug:** epic-child-small-ok
**Depends on:** S1 (active child)

- **What:** A child without a design file
- **Why:** Cover a small page that belongs to an epic
- **Includes:** One page
- **Excludes:** A design and a plan

**Outcomes:**

- The page is accepted

## Tasks

### Seed prep

Fixture task named in Depends on.

**Depends on:** —
