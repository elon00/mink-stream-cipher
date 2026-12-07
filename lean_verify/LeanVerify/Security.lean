import LeanVerify.Invariants
namespace LeanVerify
theorem mink_stream_cipher_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : mink_stream_cipherMint st amt val = none := by
  simp [mink_stream_cipherMint, hLock]

theorem mink_stream_cipher_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * mink_stream_cipherUnitCostWei) : mink_stream_cipherMint st amt val = none := by
  unfold mink_stream_cipherMint
  simp [Nat.not_le_of_lt hUnder]

theorem mink_stream_cipher_zero_owner_rejected (st : ContractState) :
    mink_stream_cipherAcceptOwner st 0 = none := by
  simp [mink_stream_cipherAcceptOwner]
end LeanVerify
