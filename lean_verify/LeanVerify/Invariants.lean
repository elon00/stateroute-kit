import LeanVerify.Transitions
namespace LeanVerify
def stateroute_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= stateroute_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
