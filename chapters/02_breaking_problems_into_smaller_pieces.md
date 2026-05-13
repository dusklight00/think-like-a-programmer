# Chapter 2. Breaking Problems Into Smaller Pieces

A student once tried to write a full note-taking app in one sitting. They had the enthusiasm, the language knowledge, and a rough idea of the interface. What they did not have was a way to make the work small enough to be thinkable. The result was a familiar kind of paralysis: too many parts, no clear first move, and a growing suspicion that the problem itself was impossible.

It was not impossible. It was undivided.

## Learning Objectives

By the end of this chapter, you should be able to:

- decompose a large problem into manageable subproblems
- distinguish decomposition from avoidance
- identify dependencies between subproblems
- define interfaces before implementation
- build momentum through small wins

## Core Concepts

Decomposition is the art of turning one scary problem into several smaller, testable problems.

A useful decomposition has these properties:

- Each piece is understandable on its own.
- Each piece has a clear purpose.
- Pieces interact through small, explicit interfaces.
- You can test pieces independently.

```text
big problem
  -> discover subproblems
  -> define interfaces
  -> solve in order
  -> integrate
  -> verify whole system
```

A common mistake is to think decomposition means simply splitting code into many files. That is organizational decomposition, not problem decomposition. The real question is: what are the natural units of understanding?

## Mental Models

Use three lenses when breaking down a problem:

### 1. Functional lens

What must the system do?

### 2. Structural lens

What parts are naturally separate?

### 3. Temporal lens

What must happen first, next, and last?

These lenses often reveal different boundaries. A checkout flow, for example, might be functionally simple but temporally complex because payment, inventory, and notification each occur in a different phase.

## Practical Example

Imagine building a file rename tool.

At first glance, the requirement seems tiny:

- take a path
- rename the file
- return success or failure

But decomposition reveals more:

1. Validate input.
2. Resolve path semantics.
3. Check permissions.
4. Handle name collisions.
5. Perform the rename.
6. Report errors clearly.

Pseudocode:

```text
function renameFile(oldPath, newPath):
    if oldPath is empty or newPath is empty:
        return error("missing path")

    if oldPath does not exist:
        return error("source not found")

    if newPath already exists:
        return error("destination exists")

    result = filesystem.rename(oldPath, newPath)
    return result
```

Now each step can be reasoned about. Notice that the decomposition exposes hidden choices. Should existing destinations be overwritten? Should directories be allowed? Should the function retry on transient failure? The act of dividing the problem is what reveals the real product questions.

## Common Beginner Mistakes

- Splitting the work before understanding the whole
- Using decomposition as procrastination
- Mixing interface design with implementation details too early
- Creating subproblems that are still too large
- Failing to name the dependencies between parts

A useful test is this: can you explain each subproblem in one sentence without mentioning the others?

## Advanced Insights

Professional decomposition is not only about size. It is about uncertainty.

The highest-value question is often: "Which part is most uncertain?" Solve that first if it reduces risk. This is why experienced engineers often build thin vertical slices instead of perfect horizontal layers. They want the smallest end-to-end path that validates the architecture.

Decomposition also changes with scale. For a script, steps can live in one file. For a service, steps may deserve modules, layers, queues, or even separate systems. The principle is the same, but the boundary becomes more important as coordination cost rises.

## Practical Walkthrough

Suppose you are building a habit tracker.

Instead of saying, "I will build the app," say:

- I need a data model for habits.
- I need a way to mark completions.
- I need a summary view.
- I need persistence.
- I need validation.

Then ask what can be tested first. Usually the data model comes before the UI. A good early version might only store one habit and one completion date. That is not trivial. It is a slice that proves the core loop.

## Exercises

1. Take a feature you want to build and split it into at least five subproblems.
2. Mark each subproblem as functional, structural, or temporal.
3. Identify the riskiest subproblem and solve that one first.
4. Write a minimal interface between two parts of the system.

## Reflection Questions

- Do you tend to divide problems too early or too late?
- Which part of your current work is the real bottleneck?
- What would happen if you built the smallest possible vertical slice first?

## Summary

Decomposition is a thinking tool. It makes the invisible structure of a problem visible and turns uncertainty into a sequence of manageable decisions.

## Key Takeaways

- Break problems by meaning, not by file count.
- Use functional, structural, and temporal lenses.
- Decomposition should reveal hidden questions, not conceal them.
- Solve the riskiest part early when possible.

## Suggested Next Chapter

Continue with [Chapter 3: Mental Models for Programmers](03_mental_models_for_programmers.md).
