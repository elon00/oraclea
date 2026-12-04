import LeanVerify.Correctness
namespace LeanVerify
def oracleaInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (oracleaMint oracleaInit 2 (2 * oracleaUnitCostWei)).isSome = true := by decide
example : oracleaMint { oracleaInit with locked := 2 } 1 oracleaUnitCostWei = none := by decide
example : oracleaAcceptOwner oracleaInit 0 = none := by decide
end LeanVerify
