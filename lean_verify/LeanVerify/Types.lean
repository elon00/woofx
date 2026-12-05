-- Grounded in woofx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def woofxUnitCostWei : Nat := 1
def woofxMaxCap : Nat := 10000
def woofxDecimals : Nat := 9
inductive WoofxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
