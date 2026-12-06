import LeanVerify.Invariants
namespace LeanVerify
theorem secgate_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : secgate_lensMint st amt val = none := by
  simp [secgate_lensMint, hLock]

theorem secgate_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * secgate_lensUnitCostWei) : secgate_lensMint st amt val = none := by
  unfold secgate_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem secgate_lens_zero_owner_rejected (st : ContractState) :
    secgate_lensAcceptOwner st 0 = none := by
  simp [secgate_lensAcceptOwner]
end LeanVerify
