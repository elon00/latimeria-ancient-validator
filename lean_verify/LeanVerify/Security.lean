import LeanVerify.Invariants
namespace LeanVerify
theorem latimeria_ancient_validator_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : latimeria_ancient_validatorMint st amt val = none := by
  simp [latimeria_ancient_validatorMint, hLock]

theorem latimeria_ancient_validator_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * latimeria_ancient_validatorUnitCostWei) : latimeria_ancient_validatorMint st amt val = none := by
  unfold latimeria_ancient_validatorMint
  simp [Nat.not_le_of_lt hUnder]

theorem latimeria_ancient_validator_zero_owner_rejected (st : ContractState) :
    latimeria_ancient_validatorAcceptOwner st 0 = none := by
  simp [latimeria_ancient_validatorAcceptOwner]
end LeanVerify
