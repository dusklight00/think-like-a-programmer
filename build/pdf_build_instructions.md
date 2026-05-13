# PDF Build Instructions

This manuscript is designed to support several publishing paths.

## Pandoc

Use Pandoc to concatenate the chapter files in order and render to PDF with XeLaTeX.

Recommended command shape:

```bash
pandoc --metadata-file=build/metadata.yaml \
  README.md \
  PREFACE.md \
  chapters/01_what_programming_really_is.md \
  chapters/02_breaking_problems_into_smaller_pieces.md \
  chapters/03_mental_models_for_programmers.md \
  chapters/04_variables_memory_and_state.md \
  chapters/05_the_art_of_debugging.md \
  chapters/06_patterns_behind_problems.md \
  chapters/07_thinking_in_algorithms.md \
  chapters/08_data_structures_as_thinking_tools.md \
  chapters/09_functions_and_abstraction.md \
  chapters/10_thinking_in_modules.md \
  chapters/11_reading_other_peoples_code.md \
  chapters/12_writing_code_humans_can_understand.md \
  chapters/13_thinking_concurrently.md \
  chapters/14_designing_for_failure.md \
  chapters/15_scaling_your_thinking.md \
  chapters/16_the_psychology_of_great_programmers.md \
  chapters/17_product_thinking_for_developers.md \
  chapters/18_communication_and_collaboration.md \
  chapters/19_thinking_like_a_system_architect.md \
  chapters/20_becoming_an_independent_thinker.md \
  ACKNOWLEDGEMENTS.md \
  ABOUT_THE_AUTHOR.md \
  GLOSSARY.md \
  REFERENCES.md \
  appendices/appendix_a_daily_exercises.md \
  appendices/appendix_b_projects_by_skill_level.md \
  appendices/appendix_c_programming_interviews.md \
  appendices/appendix_d_reading_list.md \
  -o build/think-like-a-programmer-print.pdf \
  --pdf-engine=xelatex
```

## Ebook-Friendly PDF

Create a second PDF with slightly wider line length, lower page density, and a softer typographic profile for screen reading.

Suggested settings:

- Font size: 10.5pt
- Margins: 0.85in
- Line spacing: 1.2
- Keep hyperlinks active
- Avoid orphan-heavy layouts

## LaTeX Notes

- Use XeLaTeX for Unicode support and stable font selection.
- Keep headings numbered for navigation.
- Prefer `book` or `report` class semantics.
- Build a separate cover page if you want a print jacket later.

## mdBook

To publish as a web book, map the chapter files into `SUMMARY.md` and copy the same Markdown bodies into an mdBook source tree.

Recommended benefits:

- Fast navigation
- Searchable chapters
- Easy preview while editing
- Good fit for long technical manuscripts

## wkhtmltopdf Alternative

If Pandoc + LaTeX is unavailable, convert Markdown to HTML first and render PDF with wkhtmltopdf.

Tradeoffs:

- Faster setup
- Less precise pagination
- Weaker typographic control than XeLaTeX

## Page Numbering Strategy

- Front matter: Roman numerals if rendered as a separate preface section
- Main text: Arabic numerals starting at chapter 1
- Appendices: continue the Arabic sequence

## Typography Recommendations

- Body text: a readable serif face
- Code: monospaced font with clear zero and one distinctions
- Headings: a clean sans serif or the same serif in bold weights
- Line length: approximately 60-80 characters for print

## PDF Optimization

- Embed fonts
- Preserve vector diagrams where possible
- Avoid oversized raster illustrations
- Compress images only after layout is finalized
- Keep code blocks visually crisp and contrast-safe
