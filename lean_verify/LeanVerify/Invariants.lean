import LeanVerify.Transitions
namespace LeanVerify
def mink_stream_cipherSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= mink_stream_cipherMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
