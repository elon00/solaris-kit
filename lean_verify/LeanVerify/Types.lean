-- Grounded in solaris-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def solaris_kitUnitCostWei : Nat := 100000
def solaris_kitMaxCap : Nat := 10000
def solaris_kitDecimals : Nat := 18
inductive SolarisKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
