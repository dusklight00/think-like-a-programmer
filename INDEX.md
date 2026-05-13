# Table of Contents

This book is arranged to move from fundamentals to architecture and independent judgment.

## Reading Time Estimate

- Front matter: 20 minutes
- Chapters 1-10: about 6.5 hours total
- Chapters 11-20: about 6.5 hours total
- Appendices: about 2 hours total
- Reference browsing: as needed

## Dependency Flow

```text
01 -> 02 -> 03 -> 04 -> 05 -> 06 -> 07 -> 08 -> 09 -> 10
                                        -> 11 -> 12 -> 13 -> 14
                                        -> 15 -> 16 -> 17 -> 18 -> 19 -> 20
```

The early chapters build the core mental toolkit. The middle chapters deepen algorithmic and structural thinking. The later chapters expand into concurrency, failure, product, communication, architecture, and self-directed growth.

## Chapters

1. [What Programming Really Is](chapters/01_what_programming_really_is.md) - 22 min
   - Summary: Programming is the act of building executable models of intent under uncertainty.
   - Depends on: none

2. [Breaking Problems Into Smaller Pieces](chapters/02_breaking_problems_into_smaller_pieces.md) - 24 min
   - Summary: Decomposition turns overwhelming goals into solvable units.
   - Depends on: Chapter 1

3. [Mental Models for Programmers](chapters/03_mental_models_for_programmers.md) - 24 min
   - Summary: Good programmers carry portable models for state, control, data, and time.
   - Depends on: Chapters 1-2

4. [Variables, Memory, and State](chapters/04_variables_memory_and_state.md) - 26 min
   - Summary: State is the hidden history that drives behavior.
   - Depends on: Chapters 1-3

5. [The Art of Debugging](chapters/05_the_art_of_debugging.md) - 28 min
   - Summary: Debugging is scientific reasoning applied to code.
   - Depends on: Chapters 1-4

6. [Patterns Behind Problems](chapters/06_patterns_behind_problems.md) - 26 min
   - Summary: Many hard problems are variations on a smaller set of recurring shapes.
   - Depends on: Chapters 2-5

7. [Thinking in Algorithms](chapters/07_thinking_in_algorithms.md) - 30 min
   - Summary: Algorithmic thinking is about transformations, tradeoffs, and invariants.
   - Depends on: Chapters 2-6

8. [Data Structures as Thinking Tools](chapters/08_data_structures_as_thinking_tools.md) - 28 min
   - Summary: Data structures are decisions about access, order, and meaning.
   - Depends on: Chapters 3, 6-7

9. [Functions and Abstraction](chapters/09_functions_and_abstraction.md) - 25 min
   - Summary: Abstraction names patterns without hiding responsibility.
   - Depends on: Chapters 3, 6, 8

10. [Thinking in Modules](chapters/10_thinking_in_modules.md) - 28 min
    - Summary: Modules create boundaries that preserve comprehension at scale.
    - Depends on: Chapters 4, 8-9

11. [Reading Other People's Code](chapters/11_reading_other_peoples_code.md) - 24 min
    - Summary: Reading code is reverse engineering intent, constraints, and history.
    - Depends on: Chapters 1-10

12. [Writing Code Humans Can Understand](chapters/12_writing_code_humans_can_understand.md) - 28 min
    - Summary: Readability is a design constraint, not a cosmetic preference.
    - Depends on: Chapters 5, 9-11

13. [Thinking Concurrently](chapters/13_thinking_concurrently.md) - 30 min
    - Summary: Concurrency introduces time as an adversary and a design dimension.
    - Depends on: Chapters 4-10

14. [Designing for Failure](chapters/14_designing_for_failure.md) - 30 min
    - Summary: Resilient systems assume things break and still keep serving users.
    - Depends on: Chapters 5, 10-13

15. [Scaling Your Thinking](chapters/15_scaling_your_thinking.md) - 26 min
    - Summary: Scale changes the shape of bottlenecks, feedback, and cost.
    - Depends on: Chapters 7, 10, 14

16. [The Psychology of Great Programmers](chapters/16_the_psychology_of_great_programmers.md) - 24 min
    - Summary: Expertise depends on habits of attention, humility, and recovery.
    - Depends on: Chapters 1-15

17. [Product Thinking for Developers](chapters/17_product_thinking_for_developers.md) - 24 min
    - Summary: Great engineering starts with a precise understanding of value.
    - Depends on: Chapters 11, 14-16

18. [Communication and Collaboration](chapters/18_communication_and_collaboration.md) - 26 min
    - Summary: Teams succeed when they can align on facts, tradeoffs, and decisions.
    - Depends on: Chapters 11, 12, 16-17

19. [Thinking Like a System Architect](chapters/19_thinking_like_a_system_architect.md) - 32 min
    - Summary: Architecture is the disciplined management of constraints over time.
    - Depends on: Chapters 7, 10, 13-18

20. [Becoming an Independent Thinker](chapters/20_becoming_an_independent_thinker.md) - 26 min
    - Summary: The final skill is learning how to learn, decide, and evolve without constant direction.
    - Depends on: Chapters 1-19

## Appendices

- [Appendix A: Daily Exercises](appendices/appendix_a_daily_exercises.md)
- [Appendix B: Projects by Skill Level](appendices/appendix_b_projects_by_skill_level.md)
- [Appendix C: Programming Interviews](appendices/appendix_c_programming_interviews.md)
- [Appendix D: Reading List](appendices/appendix_d_reading_list.md)
