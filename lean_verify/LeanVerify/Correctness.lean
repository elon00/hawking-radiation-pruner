import LeanVerify.Security
namespace LeanVerify
theorem hawking_radiation_pruner_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : hawking_radiation_prunerMint st amt val = some st') :
    st'.totalSupply <= hawking_radiation_prunerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold hawking_radiation_prunerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem hawking_radiation_pruner_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : hawking_radiation_prunerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold hawking_radiation_prunerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
