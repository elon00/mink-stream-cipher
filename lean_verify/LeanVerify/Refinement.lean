import LeanVerify.Correctness
namespace LeanVerify
def mink_stream_cipherInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (mink_stream_cipherMint mink_stream_cipherInit 2 (2 * mink_stream_cipherUnitCostWei)).isSome = true := by decide
example : mink_stream_cipherMint { mink_stream_cipherInit with locked := 2 } 1 mink_stream_cipherUnitCostWei = none := by decide
example : mink_stream_cipherAcceptOwner mink_stream_cipherInit 0 = none := by decide
end LeanVerify
