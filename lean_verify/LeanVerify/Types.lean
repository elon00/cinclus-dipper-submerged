-- Grounded in cinclus-dipper-submerged (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def cinclus_dipper_submergedUnitCostWei : Nat := 100000
def cinclus_dipper_submergedMaxCap : Nat := 10000
def cinclus_dipper_submergedDecimals : Nat := 18
inductive CinclusDipperSubmergedErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
