import LeanVerify.Invariants
namespace LeanVerify
theorem dragonfly_titan_rotor_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : dragonfly_titan_rotorMint st amt val = none := by
  simp [dragonfly_titan_rotorMint, hLock]

theorem dragonfly_titan_rotor_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * dragonfly_titan_rotorUnitCostWei) : dragonfly_titan_rotorMint st amt val = none := by
  unfold dragonfly_titan_rotorMint
  simp [Nat.not_le_of_lt hUnder]

theorem dragonfly_titan_rotor_zero_owner_rejected (st : ContractState) :
    dragonfly_titan_rotorAcceptOwner st 0 = none := by
  simp [dragonfly_titan_rotorAcceptOwner]
end LeanVerify
