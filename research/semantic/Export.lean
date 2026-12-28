-- Append after importing Lean and defining item0 through item(ITEM_COUNT - 1).
-- The caller substitutes the actual count for ITEM_COUNT.
open Lean in
private partial def studyAST (e : Expr) : Json :=
  match e with
  | .mdata _ a => studyAST a
  | .bvar i => .arr #[.str "v", toJson i]
  | .const n _ => .str n.toString
  | .app .. => .arr (#[.str "a", studyAST e.getAppFn] ++ e.getAppArgs.map studyAST)
  | .lam _ d b _ => .arr #[.str "l", studyAST d, studyAST b]
  | .forallE _ d b _ => .arr #[.str "f", studyAST d, studyAST b]
  | .sort .zero => .str "Prop"
  | _ => .str "UNSUPPORTED"

open Lean in
run_cmd do
  let env ← getEnv
  for i in [:ITEM_COUNT] do
    let some (.defnInfo info) := env.find? (.mkSimple s!"item{i}")
      | throwError "Expected declaration item{i}"
    IO.println s!"AST {i} {(studyAST info.value).compress}"
