import LeanVerify.Security
namespace LeanVerify
theorem dragonfly_titan_rotor_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : dragonfly_titan_rotorMint st amt val = some st') :
    st'.totalSupply <= dragonfly_titan_rotorMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold dragonfly_titan_rotorMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem dragonfly_titan_rotor_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : dragonfly_titan_rotorMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold dragonfly_titan_rotorMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
