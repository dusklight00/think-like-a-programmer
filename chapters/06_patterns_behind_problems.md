# Chapter 6. Patterns Behind Problems

A developer looking at a new task often feels they are seeing something unique. In practice, many problems are variations of older shapes: search, accumulation, filtering, scheduling, grouping, routing, retrying, or synchronizing. The challenge is not memorizing a catalog. The challenge is learning to recognize shape quickly enough to choose a good strategy.

## Learning Objectives

By the end of this chapter, you should be able to:

- recognize recurring problem shapes
- distinguish surface details from structural similarity
- map a new task to an older pattern without forcing it
- avoid premature pattern matching
- use known patterns as starting hypotheses rather than final answers

## Core Concepts

Patterns help because they reduce cognitive load. If you know a problem is a search, you already know to ask about bounds, ordering, and termination. If it is a streaming aggregation, you know to ask about incremental updates and memory use.

Common shapes include:

- search
- sort and order
- aggregate
- partition
- cache and memoize
- schedule and queue
- retry and backoff
- synchronize and coordinate

```text
problem -> identify shape -> choose strategy -> implement -> test against edge cases
```

## Mental Models

A useful habit is to ask three questions:

1. What is the stable core of this problem?
2. What changes from case to case?
3. What category of solution would I recognize if I saw it in another domain?

For example, a recommendation engine, a dependency resolver, and a task scheduler all have a flavor of graph traversal or ordering. The details differ, but the shape invites similar thinking.

## Practical Example

Suppose you need to summarize duplicate log messages.

At a surface level, this seems like a text problem. At a deeper level, it is a grouping and counting problem.

Python:

```python
from collections import Counter

def summarize(lines):
    return Counter(lines)
```

The pattern is not "use Counter because Python has it." The pattern is "count repeated items efficiently." Once you see that, you can implement it in any language.

JavaScript:

```js
function summarize(lines) {
  const counts = new Map();
  for (const line of lines) {
    counts.set(line, (counts.get(line) || 0) + 1);
  }
  return counts;
}
```

## Common Beginner Mistakes

- Forcing every problem into a familiar pattern
- Jumping to a pattern before understanding the problem
- Thinking the pattern is the solution rather than a clue
- Overlooking domain constraints that change the shape
- Missing cases where a problem combines multiple patterns

A healthy pattern habit is tentative, not dogmatic.

## Advanced Insights

The best pattern recognition is often structural rather than visual. Experienced programmers notice invariants, repeated transformations, and boundary behavior. They are not just saying, "this looks like a binary search." They are saying, "the search space is ordered, the answer is monotonic, and we can eliminate half at a time."

That is a far more powerful habit than memorizing named techniques.

There is also a danger in over-specializing on textbook patterns. Real systems often combine them:

- search + caching
- queue + retry
- aggregation + pagination
- synchronization + idempotency

When problems combine, the hardest part is usually not the algorithm itself. It is understanding which constraint dominates.

## Exercises

1. Take three problems from different domains and describe their shared shape.
2. Identify a problem that combines at least two common patterns.
3. Write a solution first in plain language, then convert the same pattern into code.
4. Explain why recognizing a pattern too early can be harmful.

## Reflection Questions

- Which patterns do you spot quickly?
- Which ones do you overlook until someone points them out?
- When have you misclassified a problem and paid for it later?

## Summary

Patterns are compressed experience. They help you choose good first hypotheses, but they should never replace careful problem understanding.

## Key Takeaways

- Many problems are variations of a smaller set of structural shapes.
- Pattern recognition should start as a hypothesis, not a conclusion.
- Real systems often combine several patterns.
- The point is not naming patterns. The point is using them to think better.

## Suggested Next Chapter

Continue with [Chapter 7: Thinking in Algorithms](07_thinking_in_algorithms.md).
