import IRHR
import Lean

set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 100000

open Lean Elab Command

private def missingNames : List Name :=
  [ Name.str Name.anonymous "_obj"
  , Name.str Name.anonymous "_neutral"
  , Name.str (Name.str (Name.str Name.anonymous "Multiset") "product") "_rarg"
  ]

run_cmd do
  let env ← getEnv
  IO.println s!"MAIN MODULE: {env.mainModule}; trust level: {env.header.trustLevel}"
  for target in missingNames do
    IO.println s!"MISSING NAME: {target}; find?={(env.find? target).isSome}; checked?={(env.checked.get.find? target).isSome}; module-index={env.getModuleIdxFor? target}"
  let mut hits := 0
  for (n, info) in env.constants.toList do
    let typeHits := info.type.getUsedConstants.filter fun c => missingNames.contains c
    let value? := info.value? (allowOpaque := true)
    let valueHits := value?.map (fun v => v.getUsedConstants.filter fun c => missingNames.contains c) |>.getD #[]
    if !typeHits.isEmpty || !valueHits.isEmpty then
      hits := hits + 1
      let moduleName := match env.getModuleIdxFor? n with
        | some idx => env.allImportedModuleNames[idx.toNat]!.toString
        | none => "<current-or-unknown>"
      IO.println s!"SOURCE: {n}; module={moduleName}; unsafe={info.isUnsafe}; partial={info.isPartial}; typeHits={typeHits}; valueHits={valueHits}"
      IO.println s!"TYPE-RAW: {repr info.type}"
      if let some v := value? then
        IO.println s!"VALUE-RAW: {repr v}"
  IO.println s!"TOTAL SOURCES WITH THESE REFERENCES: {hits}"
