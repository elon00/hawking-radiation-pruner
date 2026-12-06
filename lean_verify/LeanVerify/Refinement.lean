import LeanVerify.Correctness
namespace LeanVerify
def hawking_radiation_prunerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hawking_radiation_prunerMint hawking_radiation_prunerInit 2 (2 * hawking_radiation_prunerUnitCostWei)).isSome = true := by decide
example : hawking_radiation_prunerMint { hawking_radiation_prunerInit with locked := 2 } 1 hawking_radiation_prunerUnitCostWei = none := by decide
example : hawking_radiation_prunerAcceptOwner hawking_radiation_prunerInit 0 = none := by decide
end LeanVerify
