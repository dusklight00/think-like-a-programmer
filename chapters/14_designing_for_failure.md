# Chapter 14. Designing for Failure

Software fails. Networks fail. Databases stall. Users do unexpected things. Third-party services go down. If your design assumes perfect conditions, it will fail exactly when resilience matters most.

## Learning Objectives

By the end of this chapter, you should be able to:

- design with failure as a normal condition
- distinguish transient from permanent failures
- apply retries, timeouts, and fallbacks thoughtfully
- think in terms of graceful degradation
- reason about observability and recovery

## Core Concepts

Failure-aware design asks not "Can this break?" but "How will it break, and what happens next?"

Important tools include:

- timeouts
- retries with backoff
- circuit breakers
- validation
- idempotency
- fallbacks
- logging and metrics

```text
request -> work -> success
        -> failure -> detect -> recover or degrade
```

## Mental Models

Failures are not all the same.

- transient failures may resolve on their own
- persistent failures require intervention
- partial failures affect only some components
- cascading failures spread across dependencies

Good systems know which kind they are seeing.

## Practical Example

Suppose an API call can fail intermittently.

Naive version:

```ts
const response = await fetch(url);
return await response.json();
```

Improved version:

```ts
async function fetchWithTimeout(url: string, timeoutMs: number) {
  const controller = new AbortController();
  const timer = setTimeout(() => controller.abort(), timeoutMs);
  try {
    const response = await fetch(url, { signal: controller.signal });
    if (!response.ok) throw new Error(`HTTP ${response.status}`);
    return await response.json();
  } finally {
    clearTimeout(timer);
  }
}
```

This does not solve every failure, but it makes the failure explicit and bounded.

## Common Beginner Mistakes

- Treating retries as a universal fix
- Ignoring idempotency when repeating operations
- Hiding failures instead of handling them
- Failing to define what the system should do under stress
- Logging so little that incidents are impossible to reconstruct

A retry without a timeout can become an infinite waiting machine. A fallback without clear semantics can return misleading data.

## Advanced Insights

Resilience is not only about error handling code. It is about system shape.

Ask:

- Where are the single points of failure?
- What dependencies are outside your control?
- Which failure modes are acceptable to users?
- What is the graceful degradation story?

In distributed systems, failure is often partial and ambiguous. That means you need observability as much as you need retries. Metrics, traces, and logs are how the system explains itself during trouble.

## Exercises

1. Add a timeout to a network call in a sample program.
2. Write down the failure modes of a simple user flow.
3. Design a fallback for one dependency in your current project.
4. Explain why retries can make a problem worse if used badly.

## Reflection Questions

- Does your code make failure visible or hide it?
- Which dependencies in your systems deserve special suspicion?
- What would "graceful failure" mean for your product?

## Summary

Failure is part of the operating environment. Good design assumes it, shapes it, and communicates it clearly.

## Key Takeaways

- Design for the way systems actually fail.
- Retries, timeouts, and fallbacks must be deliberate.
- Observability is part of resilience.
- A graceful failure is often better than a hidden one.

## Suggested Next Chapter

Continue with [Chapter 15: Scaling Your Thinking](15_scaling_your_thinking.md).
