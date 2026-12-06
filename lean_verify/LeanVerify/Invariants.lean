import LeanVerify.Transitions
namespace LeanVerify
def dragonfly_titan_rotorSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= dragonfly_titan_rotorMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
