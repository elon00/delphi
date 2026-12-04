-- Grounded in delphi (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def delphiUnitCostWei : Nat := 100000
def delphiMaxCap : Nat := 10000
def delphiDecimals : Nat := 18
inductive DelphiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
