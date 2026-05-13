# Chapter 7. Thinking in Algorithms

When people hear the word algorithm, they often imagine a dry list of steps. In reality, an algorithm is a deliberate transformation: a controlled way of moving from input to output while preserving correctness and managing cost.

## Learning Objectives

By the end of this chapter, you should be able to:

- explain what an algorithm is in practical terms
- reason about correctness and complexity together
- choose between brute force and improved approaches
- identify invariants in algorithmic thinking
- turn a strategy into executable steps

## Core Concepts

An algorithm is not just a recipe. It is a method with properties.

- It must terminate.
- It must produce the right result.
- It should do so within acceptable time and space bounds.

```text
input -> process -> intermediate states -> output
        ^                         |
        |------ invariants -------|
```

Correctness says, "Does it work?" Complexity says, "At what cost?"

A beginner often stops after correctness. A stronger programmer asks whether the algorithm will still be practical when the input grows.

## Mental Models

Think of algorithms as controlled search through possibility.

- Sorting explores order.
- Searching explores locations.
- Dynamic programming explores reused subproblems.
- Greedy algorithms commit to local choices under specific conditions.

The biggest insight is that algorithm design is often the design of a good invariant:

- what remains true after each step?
- what progress is guaranteed?
- what can be safely ignored?

## Practical Example

Suppose you need to find whether a value exists in a sorted array.

A brute-force approach checks one item at a time.
A better approach uses binary search.

Pseudocode:

```text
low = 0
high = length - 1
while low <= high:
    mid = floor((low + high) / 2)
    if array[mid] == target:
        return true
    if array[mid] < target:
        low = mid + 1
    else:
        high = mid - 1
return false
```

The key idea is not the code itself. It is the invariant: the target, if present, must remain within the current range.

JavaScript:

```js
function binarySearch(array, target) {
  let low = 0;
  let high = array.length - 1;

  while (low <= high) {
    const mid = Math.floor((low + high) / 2);
    if (array[mid] === target) return true;
    if (array[mid] < target) low = mid + 1;
    else high = mid - 1;
  }

  return false;
}
```

## Common Beginner Mistakes

- Jumping to optimization before proving correctness
- Using an algorithm without understanding why it works
- Forgetting edge cases such as empty input or single-element input
- Ignoring the relationship between data structure and algorithm
- Assuming complexity only matters for large companies

Complexity matters whenever you scale beyond the size you imagined.

## Advanced Insights

Algorithmic thinking is often about choosing what not to consider.

A good algorithm reduces search space, eliminates redundant work, or reuses prior results. Many advanced techniques are simply disciplined ways of avoiding repeated effort.

Examples:

- memoization avoids recalculating the same subproblem
- divide and conquer reduces one hard problem into smaller ones
- greedy strategies exploit local structure
- graph algorithms model relationships explicitly

You do not need to memorize every algorithm to think well. You do need to learn to ask: what property would let me discard half the work?

## Exercises

1. Solve a simple problem with a brute-force algorithm and then improve it.
2. State the invariant of a loop you have written recently.
3. Compare the complexity of two ways to find duplicates in a list.
4. Explain why binary search only works under the right ordering assumption.

## Reflection Questions

- When do you reach for optimization too early?
- Which algorithmic idea feels most natural to you?
- What kind of invariant do you forget to check?

## Summary

Algorithms are structured transformations. Good algorithmic thinking connects correctness, cost, and invariants instead of treating them as separate concerns.

## Key Takeaways

- An algorithm is a method with correctness and cost properties.
- Invariants are the hidden engine of many algorithms.
- Complexity matters because scale changes the shape of the problem.
- A good algorithm removes unnecessary work.

## Suggested Next Chapter

Continue with [Chapter 8: Data Structures as Thinking Tools](08_data_structures_as_thinking_tools.md).
