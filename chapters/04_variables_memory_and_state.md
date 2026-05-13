# Chapter 4. Variables, Memory, and State

A developer once spent an hour debugging a function that "obviously" should have worked. The code looked correct. The logic looked correct. The actual bug was that a value was changing somewhere they had not noticed, and their mental model of the state was incomplete.

That story is common because state is one of the most underestimated ideas in programming. Variables are not just names for values. They are handles on memory, and memory is what makes programs change over time.

## Learning Objectives

By the end of this chapter, you should be able to:

- explain the relationship between variables, memory, and state
- identify mutable and immutable behavior
- reason about state transitions
- detect bugs caused by hidden mutation
- distinguish derived data from source data

## Core Concepts

A variable is a name. Memory is where values live. State is the set of values that matter at a given moment.

```text
name -> refers to -> value in memory -> contributes to -> state
```

The same code can behave differently if its state changes. That is why state deserves careful design.

### Mutable and Immutable Thinking

Mutable state changes in place.
Immutable state creates a new value when updated.

Python example:

```python
items = []
items.append("book")
```

TypeScript example:

```ts
const items = ["book"];
const nextItems = [...items, "pen"];
```

The choice between mutable and immutable styles is not ideological. It is about clarity, safety, performance, and the needs of the system.

## Mental Models

State is easier to manage when you ask three questions:

1. What can change?
2. Who is allowed to change it?
3. When is the change visible?

These questions help you understand whether a piece of data is local, shared, derived, or authoritative.

A useful distinction is between source state and derived state.

- Source state is the canonical truth.
- Derived state can be recomputed from source state.

Too many bugs come from storing derived values as if they were primary truth.

## Practical Example

Suppose a shopping cart stores both `items` and `total`.

If the cart changes, the total must stay in sync. That creates risk.

```ts
type Cart = {
  items: { name: string; price: number }[];
  total: number;
};
```

A safer design might compute the total when needed:

```ts
function calculateTotal(items: { price: number }[]): number {
  return items.reduce((sum, item) => sum + item.price, 0);
}
```

Now the state is smaller, and the system has fewer chances to drift out of sync.

## Common Beginner Mistakes

- Confusing variable names with the data itself
- Overusing shared mutable state
- Storing derived data without a clear update rule
- Forgetting that aliasing can make one change affect many places
- Assuming a value is local when it is actually shared

A classic bug pattern is hidden aliasing: two names refer to the same underlying object. Changing one changes the other.

## Advanced Insights

Experienced programmers think about state in terms of ownership and lifetime.

- Who owns this value?
- How long does it live?
- Who may read it?
- Who may mutate it?

These questions become crucial in concurrency, caching, distributed systems, and UI state management. They also shape your test strategy. A test that mutates global state is harder to trust than one that works from a clean setup.

Another advanced insight is that state is often a design smell when it appears in the wrong place. If too many parts of a system need to know the same state, the boundary may be wrong.

## Diagram

```text
initial state -> event -> new state -> event -> new state
```

Think of a program as a sequence of state transitions, not just as a static block of instructions.

## Exercises

1. List the mutable pieces of state in a small program you know.
2. Identify one value that should be derived instead of stored.
3. Rewrite a small mutable example in a more immutable style.
4. Draw a state transition diagram for a login or checkout flow.

## Reflection Questions

- Where in your code do you have too many shared values?
- Which bugs in your experience were really state bugs?
- When does mutability make your code simpler rather than riskier?

## Summary

Variables are names, memory is the storage, and state is the current meaningful configuration. Good programmers manage state deliberately because state is where many bugs, design flaws, and reasoning failures begin.

## Key Takeaways

- State is the program’s changing history.
- Derived state is often better computed than stored.
- Ownership, lifetime, and visibility matter.
- Hidden mutation is a frequent source of bugs.

## Suggested Next Chapter

Continue with [Chapter 5: The Art of Debugging](05_the_art_of_debugging.md).
