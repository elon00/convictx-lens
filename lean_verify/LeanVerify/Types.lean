-- Grounded in convictx-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def convictx_lensUnitCostWei : Nat := 100000
def convictx_lensMaxCap : Nat := 10000
def convictx_lensDecimals : Nat := 18
inductive ConvictxLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
