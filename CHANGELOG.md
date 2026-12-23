# Changelog

All notable changes to the General Arithmetic Operator
(OGA) project will be documented in this file.

Author: Clayton Ramos Pereira

ORCID: https://orcid.org/0009-0006-3719-4867

## [Unreleased]

### Planned

- Independent verification of selected proofs.
- Bibliographic verification.
- Preparation for arXiv submission.

## [v12] - 2026-12-23

DOI: https://doi.org/10.5281/zenodo.25547356

### Manuscript

- 63-page English manuscript.
- Final review by the author. Section 2.2 states the limits of (5) and (6) for
  principal logarithms, and Section 8.5 gives the operands and the parity
  required by Proposition 8.10.
- Proposition 9.3(b) requires the principal iterate to exist, and its proof
  treats the two implications separately.
- The abstract and the comment after Theorem 9.11 state the quantifiers and the
  range of the base.
- Paragraphs on the Lean formalization added to Sections 2 to 8, 10 and 11.
- Section 10: the axial convention holds for every nonzero real number, and
  the step from level -1 to level 0 was added.
- Section 10, "The price": the example now holds for every base. It compares
  the layered neutral elements of levels -3 and -4.
- Section 10, "The price": a finite example shows how the origin of an object
  can change a value at level -1.
- Section 11.5 names the Lean theorems behind the results of Section 11 and
  states the limits of the verification.
- Page numbers added to the reference to dos Reis and Anderson (2017).
- Notation: the letter q no longer appears in Section 6 (now eta), in the proof
  of Theorem B (now 1 - p) or in the proof of Theorem 8.12 (now rho^m).

### Formalization

- Lean 4 source containing 680 theorem declarations.
- All numbered results of the paper are formalized, with the exceptions listed
  in README.md and in Section 11.5 of the paper.
- Lake project with fixed versions of Lean and Mathlib, an axiom audit
  (lean/Audit.lean) and the record of a build from source (lean/registro).

## [v11] - 2026-12-22

### Manuscript

- 61-page English manuscript.
- Eleven sections.
- Five principal theorems (A–E).
- Twenty-two bibliographic references.

### Mathematical content

- General Arithmetic Operator M(b,n).
- Integer iterates of logarithms and exponentials.
- Real bases greater than and less than one.
- Base conversion.
- Four-level rigidity.
- Asymptotic behavior at negative levels.
- Critical threshold b = 1/16.
- Extended complex numbers.
- Marta complex numbers.
- Layered logarithms.

### Formalization

- Lean 4 source containing 365 theorem declarations.
- Formalization of the five principal results
  reported in the accompanying documentation.
- Partial formalization of the Marta complex numbers.

### Documentation

- LaTeX source.
- PDF manuscript.
- Markdown version.
- Lean source.
- Python utilities.

## Earlier versions

The historical reconstruction of versions prior to v11
will be documented separately on the basis of the
available research records.

Copyright © 2026 Clayton Ramos Pereira.
All rights reserved.
