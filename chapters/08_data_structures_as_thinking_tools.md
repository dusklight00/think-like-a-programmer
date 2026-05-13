# Chapter 8. Data Structures as Thinking Tools

Data structures are often taught as if they were inventory items: arrays, lists, stacks, queues, trees, hash maps, graphs. But a data structure is not just a container. It is a way of deciding what relationships matter and which operations should be cheap.

## Learning Objectives

By the end of this chapter, you should be able to:

- explain how a data structure shapes thinking
- choose structures based on access patterns and meaning
- distinguish representation from behavior
- understand tradeoffs among common structures
- design simple structures for specific problems

## Core Concepts

Every data structure emphasizes certain operations.

- Array: fast indexed access
- List: flexible insertion and iteration
- Stack: last-in, first-out behavior
- Queue: first-in, first-out behavior
- Hash map: fast key-based lookup
- Tree: hierarchical relationships
- Graph: general relationships

```text
question -> choose representation -> operations become easier or harder
```

A good structure makes the right operation obvious and the wrong operation awkward.

## Mental Models

Think of data structures as the shape of your thought.

If you care about order, choose a structure that preserves order.
If you care about lookup by key, choose one that makes keys central.
If you care about relationships, choose one that represents relationships directly.

A map and a list might contain the same data, but they answer different questions.

## Practical Example

Suppose you need to track active users by ID.

A list works, but it makes lookup expensive.
A hash map is better because the problem is about keyed access.

Python:

```python
active_users = {
    101: "Ava",
    102: "Ben",
    103: "Chen",
}

print(active_users.get(102))
```

The choice is not only about speed. It is about expressing the real question: "Is this ID active, and if so, who is it?"

TypeScript:

```ts
const activeUsers = new Map<number, string>();
activeUsers.set(101, "Ava");
activeUsers.set(102, "Ben");
```

## Common Beginner Mistakes

- Using one structure for everything because it is familiar
- Choosing based on syntax rather than operation cost
- Ignoring the semantic meaning of the data
- Forgetting that a structure can simplify the algorithm around it
- Treating containers as passive when they shape logic

A stack is not just a list with push and pop. It expresses a discipline: last thing in, first thing out.

## Advanced Insights

The strongest programmers think about structures at multiple levels:

- representation level: how is data stored?
- access level: how is data retrieved?
- concurrency level: who may mutate it and when?
- domain level: what real-world meaning does it model?

A graph, for example, is not only an adjacency list. It might represent dependencies, social connections, or routing paths. The domain meaning determines the questions you ask.

A powerful design move is to create a small custom structure when the problem has distinctive semantics. A well-named type can prevent misuse better than comments can.

## Diagram

```text
meaning -> representation -> operations -> constraints -> implementation
```

## Exercises

1. Reimplement a problem using a different data structure and compare the tradeoffs.
2. Explain why a queue is better than a stack for certain workflows.
3. List the operations your current project performs most often.
4. Design a tiny structure for a domain-specific problem.

## Reflection Questions

- Do you choose data structures by habit or by fit?
- Which structure do you understand only at the syntax level?
- Where does your current code carry the wrong representation?

## Summary

Data structures are design tools. They shape what is easy, what is hard, and what the program naturally means.

## Key Takeaways

- Data structures are decisions about access, order, and meaning.
- The right structure makes correct behavior easier to express.
- Representation and behavior should reinforce each other.
- A custom structure can be a clarity improvement, not just an optimization.

## Suggested Next Chapter

Continue with [Chapter 9: Functions and Abstraction](09_functions_and_abstraction.md).
