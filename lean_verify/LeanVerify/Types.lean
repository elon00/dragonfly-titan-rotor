-- Grounded in dragonfly-titan-rotor (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def dragonfly_titan_rotorUnitCostWei : Nat := 100000
def dragonfly_titan_rotorMaxCap : Nat := 10000
def dragonfly_titan_rotorDecimals : Nat := 18
inductive DragonflyTitanRotorErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
