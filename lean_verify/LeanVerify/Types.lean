-- Grounded in tantal (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def tantalUnitCostWei : Nat := 1
def tantalMaxCap : Nat := 10000
def tantalDecimals : Nat := 9
inductive TantalErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
