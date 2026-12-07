-- Grounded in hawking-radiation-pruner (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hawking_radiation_prunerUnitCostWei : Nat := 100000
def hawking_radiation_prunerMaxCap : Nat := 10000
def hawking_radiation_prunerDecimals : Nat := 18
inductive HawkingRadiationPrunerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
