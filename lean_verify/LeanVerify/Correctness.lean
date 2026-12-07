import LeanVerify.Security
namespace LeanVerify
theorem pluto_dark_indexer_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : pluto_dark_indexerMint st amt val = some st') :
    st'.totalSupply <= pluto_dark_indexerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold pluto_dark_indexerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem pluto_dark_indexer_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : pluto_dark_indexerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold pluto_dark_indexerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
