import LeanVerify.Invariants
namespace LeanVerify
theorem voltax_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : voltax_kitMint st amt val = none := by
  simp [voltax_kitMint, hLock]

theorem voltax_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * voltax_kitUnitCostWei) : voltax_kitMint st amt val = none := by
  unfold voltax_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem voltax_kit_zero_owner_rejected (st : ContractState) :
    voltax_kitAcceptOwner st 0 = none := by
  simp [voltax_kitAcceptOwner]
end LeanVerify
