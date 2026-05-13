#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
OUT_DIR="$ROOT_DIR/build/output"
mkdir -p "$OUT_DIR"

SOURCE_FILES=(
  "$ROOT_DIR/README.md"
  "$ROOT_DIR/PREFACE.md"
  "$ROOT_DIR/chapters/01_what_programming_really_is.md"
  "$ROOT_DIR/chapters/02_breaking_problems_into_smaller_pieces.md"
  "$ROOT_DIR/chapters/03_mental_models_for_programmers.md"
  "$ROOT_DIR/chapters/04_variables_memory_and_state.md"
  "$ROOT_DIR/chapters/05_the_art_of_debugging.md"
  "$ROOT_DIR/chapters/06_patterns_behind_problems.md"
  "$ROOT_DIR/chapters/07_thinking_in_algorithms.md"
  "$ROOT_DIR/chapters/08_data_structures_as_thinking_tools.md"
  "$ROOT_DIR/chapters/09_functions_and_abstraction.md"
  "$ROOT_DIR/chapters/10_thinking_in_modules.md"
  "$ROOT_DIR/chapters/11_reading_other_peoples_code.md"
  "$ROOT_DIR/chapters/12_writing_code_humans_can_understand.md"
  "$ROOT_DIR/chapters/13_thinking_concurrently.md"
  "$ROOT_DIR/chapters/14_designing_for_failure.md"
  "$ROOT_DIR/chapters/15_scaling_your_thinking.md"
  "$ROOT_DIR/chapters/16_the_psychology_of_great_programmers.md"
  "$ROOT_DIR/chapters/17_product_thinking_for_developers.md"
  "$ROOT_DIR/chapters/18_communication_and_collaboration.md"
  "$ROOT_DIR/chapters/19_thinking_like_a_system_architect.md"
  "$ROOT_DIR/chapters/20_becoming_an_independent_thinker.md"
  "$ROOT_DIR/ACKNOWLEDGEMENTS.md"
  "$ROOT_DIR/ABOUT_THE_AUTHOR.md"
  "$ROOT_DIR/GLOSSARY.md"
  "$ROOT_DIR/REFERENCES.md"
  "$ROOT_DIR/appendices/appendix_a_daily_exercises.md"
  "$ROOT_DIR/appendices/appendix_b_projects_by_skill_level.md"
  "$ROOT_DIR/appendices/appendix_c_programming_interviews.md"
  "$ROOT_DIR/appendices/appendix_d_reading_list.md"
)

pandoc \
  --metadata-file="$ROOT_DIR/build/metadata.yaml" \
  --toc --toc-depth=3 --number-sections \
  --pdf-engine=xelatex \
  --output="$OUT_DIR/think-like-a-programmer-print.pdf" \
  "${SOURCE_FILES[@]}"

pandoc \
  --metadata-file="$ROOT_DIR/build/metadata.yaml" \
  --toc --toc-depth=2 --number-sections \
  --variable=geometry:margin=0.85in \
  --variable=fontsize:10.5pt \
  --pdf-engine=xelatex \
  --output="$OUT_DIR/think-like-a-programmer-ebook.pdf" \
  "${SOURCE_FILES[@]}"
