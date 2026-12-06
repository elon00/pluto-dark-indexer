import LeanVerify.Correctness
namespace LeanVerify
def pluto_dark_indexerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (pluto_dark_indexerMint pluto_dark_indexerInit 2 (2 * pluto_dark_indexerUnitCostWei)).isSome = true := by decide
example : pluto_dark_indexerMint { pluto_dark_indexerInit with locked := 2 } 1 pluto_dark_indexerUnitCostWei = none := by decide
example : pluto_dark_indexerAcceptOwner pluto_dark_indexerInit 0 = none := by decide
end LeanVerify
