# Chapter 10. Thinking in Modules

If functions package behavior, modules package responsibility. A module is a boundary around concepts that belong together. Good modules help a human reader hold a smaller, more coherent story in working memory.

## Learning Objectives

By the end of this chapter, you should be able to:

- define module boundaries by responsibility
- distinguish cohesion from coupling
- recognize when a module is doing too much
- design interfaces that protect invariants
- see module structure as an architecture decision

## Core Concepts

A module should usually have:

- one primary purpose
- a small public surface
- coherent internal rules
- minimal dependence on unrelated details

```text
module boundary
  public interface -> stable contract
  internal details  -> implementation choice
```

Modules exist because large programs cannot be understood all at once. They let different parts of the system vary independently.

## Mental Models

Think of a module as a promise:

- what it does
- what it hides
- what it guarantees
- what it refuses to expose

The best module boundaries often follow domain concepts rather than technical layers. For example, an `Orders` module may be more natural than a generic `DatabaseUtils` module.

## Practical Example

Imagine a simple billing system.

Bad structure:

- one file handles invoices
- same file handles formatting
- same file handles emailing
- same file handles database access

Better structure:

- `invoice` module: invoice rules and calculations
- `mailer` module: sending messages
- `storage` module: persistence
- `reporting` module: views and summaries

JavaScript pseudo-structure:

```js
// invoice.js
export function calculateTotal(items) {
  /* ... */
}
export function createInvoice(customer, items) {
  /* ... */
}
```

Now the module boundary makes the rules easier to test and change.

## Common Beginner Mistakes

- Making modules based on technical convenience alone
- Exposing internal details everywhere
- Allowing one module to become a dumping ground
- Creating too many tiny modules with no coherent purpose
- Ignoring the shape of dependencies

A module that is easy to import but hard to explain is often poorly designed.

## Advanced Insights

Module design is really dependency design.

Ask:

- Which direction does knowledge flow?
- Which module is the source of truth?
- Which boundary is most likely to change?
- Where should coupling be intentionally low?

Good modular design reduces the number of places that must change when business rules change. That is why modules are one of the most important leverage points in software engineering.

A strong module often owns its own invariants. It should be hard to put the module into an invalid state from the outside.

## Diagram

```text
[caller] -> [public API] -> [module internals]
                |
                v
           stable contract
```

## Exercises

1. Break a small script into two or three modules with clearer responsibilities.
2. Identify one module in a project that has too many reasons to change.
3. Describe the public contract of a module in plain English.
4. Draw the dependency directions in a codebase you know.

## Reflection Questions

- Which boundary in your code is too porous?
- What would be easier if one module knew less about another?
- Where do your modules reflect domain concepts well?

## Summary

Modules create understandable boundaries. They make large systems comprehensible by organizing responsibility, reducing coupling, and protecting meaning.

## Key Takeaways

- Modules are boundaries around responsibility.
- Cohesion and low coupling improve understanding and changeability.
- A module should protect its own invariants.
- Good architecture starts with good boundaries.

## Suggested Next Chapter

Continue with [Chapter 11: Reading Other People's Code](11_reading_other_peoples_code.md).
