# Changelog

## 6.4.1 - 2026-12-27

- Highlight an installed operator (`ZZ + QQ := …`, `Sequence_* := …`) as
  `@operator` instead of `@function.method`, as everywhere else.
- Leave semantic highlighting to the language server: drop the captures of
  subscripts (`R_0` as `@property`), numbers coerced into a ring (`2_QQ` as
  `@number`), and `importFrom_Core` / `exportFrom_Core`.
- Highlight a quoted operator (`symbol +`) as `@operator` instead of `@variable`.
- Highlight `then` and `else` of a `try` as `@keyword.conditional`, and `local`,
  `global`, `symbol`, `threadVariable`, `threadLocal` as `@keyword`.

## 6.4.0 - 2026-11-18

- Parse Core's Unicode operator synonyms (`⊗ ← → ⇒ ≠ ⊕ ≪ ≫ ∧ ∨ ≤ ≥ ⊢`) exactly
  like their ASCII twins; they appear in the tree as the twin's node.
- Reject operator words as symbols: a lone `∧`, `·` or `·=` is a syntax error.
- Reject `Core$` spellings of continuation words (`Core$then`, `Core$do`, …)
  and bare `Core$and`, `Core$SPACE` and similar, matching Macaulay2.
- Treat U+2180–U+218F as operator characters, so `ↀ=` is one symbol.
- Stop keyword lookahead from truncating non-ASCII identifiers (`x Ŵhen` no
  longer reads as `x then`).
- Keep error recovery local: a syntax error no longer turns the rest of the
  file into raw-string content.
- Highlight binary `.` and `#` as punctuation; `.?`, `#?` and prefix `#` stay
  operators. Their right operands no longer get a custom `@property` capture.
- Highlight `Error` as `@error`, and `exit`, `end`, `quit`, `restart` as
  `@keyword.directive`.

## 6.3.4 - 2026-10-28

- Ship the Wasm parser in the npm package.
- Ship a prebuilt Node binary for Linux x64, so installing there needs no
  compiler.
- Include `tree-sitter.json` in the crate.

## 6.3.3 - 2026-10-28

- Relicense under MIT OR Apache-2.0.
- Add author, homepage, documentation, and issue tracker links to the
  package metadata.

## 6.3.2 - 2026-10-18

- Remove the screenshot from the README.

## 6.3.1 - 2026-10-18

- Add Python bindings exporting the parser and all queries.
- Correct the package name in the Node type declarations example.
- Remove unused scaffolding for bindings this grammar does not ship.
- Rewrite the README with usage for every binding and Neovim setup.
- Extend the generated installation corpus with explicit and implicit
  adjacency installations.

## 6.3.0 - 2026-10-18

- Group keywords by the construct that introduces them: `when`, `list`, and
  loop `do` are `@keyword.repeat`; `then`, `else`, and `do` of a `try` are
  `@keyword.exception`; `shield` is no longer also captured as
  `@keyword.debug`.
- Capture installed methods as `@function.method` instead of `@label`.
- Highlight `and`, `or`, `xor`, and `not` as `@operator` instead of
  `@keyword.operator`; `not` is never captured as an installed method.
- Highlight a capitalized adjacency installation operand (`Matrix Vector :=`)
  as `@type.parameter` in the CLI and Rust highlighters.
- Drop redundant text predicates from keyword patterns; Core-qualified keywords
  share the node of their bare spelling.
- Document the highlight captures in `docs/highlight-queries.md` and assert them
  in `test/highlight/`.

## 6.2.0 - 2026-09-04

- Preserve complete `if` and `for` expressions when they are operands of
  implicit application or another operator, including multiline forms.
- Add regression coverage for nested applications, loop clauses, enclosing
  `else` boundaries, and control expressions inside delimited lambda bodies.
- Deprecate the compatibility query copies under `queries/macaulay2`; consumers
  should migrate to `queries/*.scm` before those copies are removed in 7.x.

## 3.0.0 - 2026-07-22

- Rename cobinding syntax to `quote_expression` and align its grammar,
  generated corpus, and highlighting queries.
- Model top-level cells and multiline test inputs in their real global scope.
- Correct comma-list and semicolon handling, including quotes of punctuation.
- Keep semicolon separation as a literal syntax token while hiding the
  implementation-only wrapper from named CST nodes.
- Add support and tests for the `finish` keyword.
