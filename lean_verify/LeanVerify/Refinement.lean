import LeanVerify.Correctness
namespace LeanVerify
def dragonfly_titan_rotorInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (dragonfly_titan_rotorMint dragonfly_titan_rotorInit 2 (2 * dragonfly_titan_rotorUnitCostWei)).isSome = true := by decide
example : dragonfly_titan_rotorMint { dragonfly_titan_rotorInit with locked := 2 } 1 dragonfly_titan_rotorUnitCostWei = none := by decide
example : dragonfly_titan_rotorAcceptOwner dragonfly_titan_rotorInit 0 = none := by decide
end LeanVerify
