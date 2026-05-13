# Chapter 13. Thinking Concurrently

Concurrency is where time becomes a design problem. In single-threaded thinking, you can imagine one thing happening after another in a neat sequence. In concurrent systems, multiple tasks overlap, and the order of effects matters more than the order you intended.

## Learning Objectives

By the end of this chapter, you should be able to:

- explain why concurrency complicates reasoning
- distinguish concurrency from parallelism
- identify race conditions and shared state risks
- use synchronization concepts at a conceptual level
- think clearly about ordering and coordination

## Core Concepts

Concurrency means dealing with overlapping tasks.
Parallelism means actually doing work at the same time.
A system can be concurrent without being parallel, and vice versa.

```text
time -> task A ----
      ->    task B ----
      ->        task C ----
```

The hard part is not the overlap itself. It is the uncertainty about who sees what state and when.

## Mental Models

Useful concurrency questions:

- What can happen at the same time?
- What state is shared?
- What ordering matters?
- What should be atomic?
- What happens when timing changes?

Concurrently correct code should still make sense if events happen in an unlucky order.

## Practical Example

A naive JavaScript example might look harmless:

```js
let count = 0;

async function increment() {
  const current = count;
  await wait();
  count = current + 1;
}
```

If two calls overlap, one update can overwrite the other. The bug is not syntax. It is timing.

A safer design often avoids shared mutable state or protects it with coordination logic.

Pseudocode:

```text
lock state
read current value
compute new value
write new value
unlock state
```

## Common Beginner Mistakes

- Treating concurrent code as if it were sequential
- Sharing mutable state without a clear rule
- Ignoring ordering guarantees
- Assuming timing is stable
- Confusing "works in testing" with "is safe under load"

Concurrency bugs are often rare, which makes them easy to underestimate and hard to reproduce.

## Advanced Insights

A professional concurrency mindset focuses on ownership, coordination, and idempotency.

- Ownership: who controls a piece of data?
- Coordination: how do tasks agree on order?
- Idempotency: can an operation safely happen more than once?

These ideas matter in queues, user interfaces, distributed systems, and background jobs alike.

Sometimes the best concurrency strategy is to reduce it. Make operations serial where correctness matters, and add concurrency only where the benefit is worth the complexity.

## Exercises

1. Explain a race condition in your own words.
2. Identify a piece of shared mutable state in a concurrent system.
3. Rewrite a risky concurrent design so that one component owns the state.
4. List the ordering assumptions in a workflow you use regularly.

## Reflection Questions

- Where have you seen timing bugs that looked random at first?
- What state in your systems should never be shared casually?
- When is concurrency worth the additional complexity?

## Summary

Concurrency forces you to reason about overlap, ordering, and ownership. The key skill is to design systems that remain correct even when time stops behaving politely.

## Key Takeaways

- Concurrency is about overlapping tasks.
- Shared mutable state is the main source of risk.
- Ordering assumptions should be made explicit.
- Simpler coordination often beats clever concurrency.

## Suggested Next Chapter

Continue with [Chapter 14: Designing for Failure](14_designing_for_failure.md).
