import LeanVerify.Invariants
namespace LeanVerify
theorem oraclea_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : oracleaMint st amt val = none := by
  simp [oracleaMint, hLock]

theorem oraclea_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * oracleaUnitCostWei) : oracleaMint st amt val = none := by
  unfold oracleaMint
  simp [Nat.not_le_of_lt hUnder]

theorem oraclea_zero_owner_rejected (st : ContractState) :
    oracleaAcceptOwner st 0 = none := by
  simp [oracleaAcceptOwner]
end LeanVerify
