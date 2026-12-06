-- Grounded in pluto-dark-indexer (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def pluto_dark_indexerUnitCostWei : Nat := 100000
def pluto_dark_indexerMaxCap : Nat := 10000
def pluto_dark_indexerDecimals : Nat := 18
inductive PlutoDarkIndexerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
