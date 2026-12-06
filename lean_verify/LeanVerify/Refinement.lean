import LeanVerify.Correctness
namespace LeanVerify
def physeter_deep_dive_archiveInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (physeter_deep_dive_archiveMint physeter_deep_dive_archiveInit 2 (2 * physeter_deep_dive_archiveUnitCostWei)).isSome = true := by decide
example : physeter_deep_dive_archiveMint { physeter_deep_dive_archiveInit with locked := 2 } 1 physeter_deep_dive_archiveUnitCostWei = none := by decide
example : physeter_deep_dive_archiveAcceptOwner physeter_deep_dive_archiveInit 0 = none := by decide
end LeanVerify
