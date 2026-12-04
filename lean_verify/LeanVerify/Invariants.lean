import LeanVerify.Transitions
namespace LeanVerify
def oracleaSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= oracleaMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
