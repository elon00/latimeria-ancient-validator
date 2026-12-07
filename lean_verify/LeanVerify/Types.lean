-- Grounded in latimeria-ancient-validator (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def latimeria_ancient_validatorUnitCostWei : Nat := 100000
def latimeria_ancient_validatorMaxCap : Nat := 10000
def latimeria_ancient_validatorDecimals : Nat := 18
inductive LatimeriaAncientValidatorErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
