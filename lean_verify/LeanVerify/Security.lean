import LeanVerify.Invariants
namespace LeanVerify
theorem convictx_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : convictx_lensMint st amt val = none := by
  simp [convictx_lensMint, hLock]

theorem convictx_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * convictx_lensUnitCostWei) : convictx_lensMint st amt val = none := by
  unfold convictx_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem convictx_lens_zero_owner_rejected (st : ContractState) :
    convictx_lensAcceptOwner st 0 = none := by
  simp [convictx_lensAcceptOwner]
end LeanVerify
