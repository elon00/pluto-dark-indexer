import LeanVerify.Invariants
namespace LeanVerify
theorem pluto_dark_indexer_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : pluto_dark_indexerMint st amt val = none := by
  simp [pluto_dark_indexerMint, hLock]

theorem pluto_dark_indexer_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * pluto_dark_indexerUnitCostWei) : pluto_dark_indexerMint st amt val = none := by
  unfold pluto_dark_indexerMint
  simp [Nat.not_le_of_lt hUnder]

theorem pluto_dark_indexer_zero_owner_rejected (st : ContractState) :
    pluto_dark_indexerAcceptOwner st 0 = none := by
  simp [pluto_dark_indexerAcceptOwner]
end LeanVerify
