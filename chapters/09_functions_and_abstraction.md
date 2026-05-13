# Chapter 9. Functions and Abstraction

One of the most valuable habits in programming is learning to name a piece of thought well enough that you can use it again. Functions are how we package behavior. Abstractions are how we package understanding.

## Learning Objectives

By the end of this chapter, you should be able to:

- explain the purpose of functions beyond reuse
- distinguish abstraction from hiding
- design function boundaries around responsibility
- identify when a function is too large or too small
- use abstraction to reduce cognitive load

## Core Concepts

A function groups steps behind a name.
An abstraction groups meaning behind a simpler interface.

```text
call site -> function name -> behavior hidden behind clear contract
```

Good abstraction does not erase detail. It preserves the detail that matters and hides the detail that distracts.

## Mental Models

Ask three questions when deciding whether to create a function:

1. Does this sequence have a name?
2. Does this sequence have a stable purpose?
3. Would reusing it improve understanding, not just reduce lines?

A function should usually do one coherent thing, but "one thing" is a question of meaning, not lines of code.

## Practical Example

Suppose you repeatedly validate user input.

Without abstraction:

```python
if not email:
    raise ValueError("missing email")
if "@" not in email:
    raise ValueError("invalid email")
```

With abstraction:

```python
def validate_email(email: str) -> None:
    if not email:
        raise ValueError("missing email")
    if "@" not in email:
        raise ValueError("invalid email")
```

Now the caller can express intent:

```python
validate_email(user_email)
```

The gain is not only reuse. It is clarity of purpose.

TypeScript example:

```ts
function normalizeName(name: string): string {
  return name.trim().toLowerCase();
}
```

This function is valuable because it names a stable concept in the domain.

## Common Beginner Mistakes

- Creating functions just to make code shorter
- Hiding complex logic behind vague names
- Passing too many unrelated parameters
- Making functions that mix multiple responsibilities
- Abstraction that is too generic to be useful

If a function has a name like `handleStuff`, the abstraction probably failed.

## Advanced Insights

The most useful abstractions often emerge from repeated friction.

If you keep writing the same three-step process, a function may help.
If you keep explaining the same concept, a type or module may help.
If you keep fixing the same bug class, a higher-level abstraction may be needed.

A deeper insight is that abstraction introduces a new commitment. Once you name something, you are promising that the concept is stable enough to be worth naming. That is why abstraction design is as much about restraint as invention.

Functions also carry contracts:

- inputs they expect
- outputs they guarantee
- errors they may raise
- side effects they may cause

The clearer the contract, the easier the function is to trust.

## Exercises

1. Extract a small function from repeated code and compare the result.
2. Rename a vague function so that its responsibility is obvious.
3. Write a function contract in plain English before coding it.
4. Find one abstraction in your current code that is too broad.

## Reflection Questions

- Do you create functions to name ideas, or only to avoid duplication?
- Which function in your code hides too much?
- Where would a clearer abstraction reduce mistakes?

## Summary

Functions are named behavior, and abstractions are disciplined simplifications. Good abstractions make programs easier to understand without weakening the truth they must carry.

## Key Takeaways

- Functions are for naming behavior, not just saving space.
- Abstractions should reduce cognitive load.
- Good names are part of the contract.
- Restraint is a crucial part of abstraction design.

## Suggested Next Chapter

Continue with [Chapter 10: Thinking in Modules](10_thinking_in_modules.md).
