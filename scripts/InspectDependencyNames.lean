import IRHR
import Lean

set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 100000

open Lean Elab Command

private def nameFromParts (parts : List String) : Name :=
  parts.foldl (fun parent part => Name.str parent part) Name.anonymous

private def missingNames : List Name :=
  [ nameFromParts ["_obj"]
  , nameFromParts ["_neutral"]
  , nameFromParts ["Multiset", "product", "_rarg"]
  ]

private def sourceNames : List Name :=
  [ nameFromParts ["IRHR", "counterexamplePolynomial", "_cstage2"]
  , nameFromParts ["IRHR", "counterexamplePolynomial", "_closed_2", "_cstage2"]
  , nameFromParts ["IRHR", "rectangle", "_cstage2"]
  , nameFromParts ["IRHR", "counterexamplePolynomial", "_closed_1", "_cstage2"]
  , nameFromParts ["Nat", "cast", "_at", "IRHR", "counterexamplePolynomial", "_spec_1", "_cstage2"]
  , nameFromParts ["IRHR", "eulerDomain", "_cstage2"]
  ]

private def declKind : ConstantInfo → String
  | .axiomInfo _ => "axiom"
  | .defnInfo _ => "definition"
  | .thmInfo _ => "theorem"
  | .opaqueInfo _ => "opaque"
  | .quotInfo _ => "quotient"
  | .inductInfo _ => "inductive"
  | .ctorInfo _ => "constructor"
  | .recInfo _ => "recursor"

run_cmd do
  let env ← getEnv
  IO.println s!"MAIN MODULE: {env.mainModule}; trust level: {env.header.trustLevel}"
  for target in missingNames do
    let moduleIndex := match env.getModuleIdxFor? target with
      | some idx => toString idx.toNat
      | none => "none"
    IO.println s!"MISSING NAME: {target}; kernel-constant={(env.find? target).isSome}; checked-constant={(env.checked.get.find? target).isSome}; module-index={moduleIndex}"
  for source in sourceNames do
    match env.find? source with
    | none =>
      IO.println s!"SOURCE NOT FOUND IN KERNEL CONSTANT MAP: {source}"
    | some info =>
      let typeConsts := info.type.getUsedConstants
      let valueConsts := match info.value? (allowOpaque := true) with
        | some value => value.getUsedConstants
        | none => #[]
      let typeHits := typeConsts.filter fun n => missingNames.contains n
      let valueHits := valueConsts.filter fun n => missingNames.contains n
      let moduleName := match env.getModuleIdxFor? source with
        | some idx => env.allImportedModuleNames[idx.toNat]!.toString
        | none => "<current-or-unknown>"
      IO.println s!"SOURCE: {source}; kind={declKind info}; module={moduleName}; unsafe={info.isUnsafe}; partial={info.isPartial}"
      IO.println s!"TYPE: constants={typeConsts.size}; missing={reprStr typeHits}"
      IO.println s!"VALUE: constants={valueConsts.size}; missing={reprStr valueHits}"
