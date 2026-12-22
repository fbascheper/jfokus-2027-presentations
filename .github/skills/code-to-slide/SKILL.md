---
name: code-to-slide
description: Turns demo code and tests into slide content. Use when a slide shows code.
---

# Skill: Code to Slide Extraction

## Input
- Java test, controller, or schema

## Output
- Slide content that explains intent, not syntax

## Method
- Look at names first
- Then annotations
- Then control flow

## Example
@Test
void fetchOrderWithItems()

→ Slide idea:
"One query, multiple resources"
