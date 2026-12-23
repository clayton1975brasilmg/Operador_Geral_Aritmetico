import OGA
import Lean.Elab.Command
import Lean.Util.CollectAxioms

/-!
Axiom audit of `OGA.lean`: prints the axioms used by every theorem of the file,
fails if any of them is not one of the three standard axioms of Lean, and
counts the theorems. The count includes the fields of structures that are
proofs, which the source does not declare with `theorem`. Run with `lake env lean Audit.lean`.
-/

open Lean Elab Command

run_cmd do
  let env ← getEnv
  let some idx := env.getModuleIdx? `OGA | throwError "module OGA not found"
  let allowed : List Name := [``propext, ``Classical.choice, ``Quot.sound]
  let mut thms : Array Name := #[]
  let mut own : Array Name := #[]
  for (n, c) in env.constants.map₁.toList do
    if env.getModuleIdxFor? n == some idx then
      match c with
      | .thmInfo _ => if (← findDeclarationRanges? n).isSome && !n.isInternal then thms := thms.push n
      | .axiomInfo _ => own := own.push n
      | _ => pure ()
  let mut lines := ""
  let mut bad : Array Name := #[]
  for n in thms.qsort Name.lt do
    let ax ← collectAxioms n
    let ax := ax.qsort Name.lt
    unless ax.all (allowed.contains ·) do bad := bad.push n
    lines := lines ++ s!"{n}: {ax.toList}\n"
  IO.println lines
  IO.println s!"theorems: {thms.size}"
  IO.println s!"axioms declared in OGA.lean: {own.toList}"
  IO.println s!"theorems that use anything beyond propext, Classical.choice, Quot.sound: {bad.toList}"
  unless own.isEmpty && bad.isEmpty do throwError "axiom audit failed"
