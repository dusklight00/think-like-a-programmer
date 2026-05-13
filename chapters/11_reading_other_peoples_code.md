# Chapter 11. Reading Other People's Code

Many programmers learn to write code before they learn to read it well. That order is understandable, but it creates a hidden cost: when you cannot read code fluently, every unfamiliar codebase feels hostile. Reading other people's code is one of the fastest ways to become a better engineer because it trains you to infer intent, structure, and constraints from evidence rather than from your own habits.

## Learning Objectives

By the end of this chapter, you should be able to:

- infer intent from unfamiliar code
- trace control flow without getting lost
- identify domain concepts and module boundaries
- distinguish incidental detail from important design choices
- use reading to improve your own code

## Core Concepts

Reading code is reverse engineering a conversation between the original author and the problem they were solving.

A useful sequence is:

1. Find the entry point.
2. Identify the data that flows through the code.
3. Locate the boundaries and abstractions.
4. Ask what assumption each piece depends on.
5. Reconstruct the reason the code exists.

```text
source code -> control flow -> data flow -> constraints -> intent
```

## Mental Models

When reading code, use a layered approach:

- surface layer: names, files, function signatures
- behavior layer: what happens when it runs
- design layer: why this structure exists
- history layer: what probably changed over time

The history layer matters because code is often the fossil record of previous decisions. A strange branch may be there because a once-rare failure is now common in production.

## Practical Example

Suppose you encounter this TypeScript snippet:

```ts
function normalizeEmail(email: string): string {
  return email.trim().toLowerCase();
}
```

A quick read says, "It normalizes email." A better read asks:

- Is lowercasing always valid for email addresses?
- Is this for lookup, display, or storage?
- What other canonicalization rules exist?

The code is small, but the real task is learning to ask the right questions.

If the function is part of a login system, you may discover that its purpose is not correctness in the abstract. It is consistency for matching user records. That context changes how you judge it.

## Common Beginner Mistakes

- Reading linearly without forming hypotheses
- Treating unfamiliar names as if they were obvious
- Ignoring tests, comments, and surrounding files
- Believing a first impression too strongly
- Getting stuck on implementation details before understanding purpose

A good code reader alternates between zooming in and zooming out.

## Advanced Insights

The best way to read code is not to read everything equally. It is to identify the spine of the system.

Ask:

- What is the main path?
- What are the rare branches?
- Which files are stable and which are volatile?
- Which functions seem central to the domain?

This makes code reading economical. You do not need to understand every line before you understand the architecture.

Another advanced skill is distinguishing style from substance. A codebase may use naming conventions, wrappers, or helper layers that are mostly aesthetic. Focus on the structures that affect behavior and change risk.

## Exercises

1. Choose a small open-source file and summarize its purpose in three sentences.
2. Identify the entry point and dependency chain of a function you have never seen before.
3. Find one code smell in a readable project and explain why it matters.
4. Read a test file before the implementation file and infer what the code must do.

## Reflection Questions

- Do you try to understand too much too soon?
- Which clues help you most when entering a new codebase?
- What did you learn about your own code by reading someone else’s?

## Summary

Reading code is a skill of inference. It builds your ability to reconstruct meaning from structure and improves both maintenance and design judgment.

## Key Takeaways

- Code reading is reverse engineering intent.
- Entry points, tests, and module boundaries provide the best clues.
- Good readers move between detail and structure.
- The codebase always tells a story if you know how to listen.

## Suggested Next Chapter

Continue with [Chapter 12: Writing Code Humans Can Understand](12_writing_code_humans_can_understand.md).
