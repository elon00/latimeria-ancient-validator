import LeanVerify.Correctness
namespace LeanVerify
def latimeria_ancient_validatorInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (latimeria_ancient_validatorMint latimeria_ancient_validatorInit 2 (2 * latimeria_ancient_validatorUnitCostWei)).isSome = true := by decide
example : latimeria_ancient_validatorMint { latimeria_ancient_validatorInit with locked := 2 } 1 latimeria_ancient_validatorUnitCostWei = none := by decide
example : latimeria_ancient_validatorAcceptOwner latimeria_ancient_validatorInit 0 = none := by decide
end LeanVerify
