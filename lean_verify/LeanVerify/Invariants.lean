import LeanVerify.Transitions
namespace LeanVerify
def dvpx_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= dvpx_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
