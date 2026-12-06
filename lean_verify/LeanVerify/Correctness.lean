import LeanVerify.Security
namespace LeanVerify
theorem voltax_kit_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : voltax_kitMint st amt val = some st') :
    st'.totalSupply <= voltax_kitMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold voltax_kitMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem voltax_kit_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : voltax_kitMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold voltax_kitMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
