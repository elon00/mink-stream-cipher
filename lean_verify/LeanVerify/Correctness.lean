import LeanVerify.Security
namespace LeanVerify
theorem mink_stream_cipher_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : mink_stream_cipherMint st amt val = some st') :
    st'.totalSupply <= mink_stream_cipherMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold mink_stream_cipherMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem mink_stream_cipher_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : mink_stream_cipherMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold mink_stream_cipherMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
