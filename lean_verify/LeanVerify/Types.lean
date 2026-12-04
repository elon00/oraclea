-- Grounded in oraclea (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def oracleaUnitCostWei : Nat := 1
def oracleaMaxCap : Nat := 10000
def oracleaDecimals : Nat := 9
inductive OracleaErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
