import LeanVerify.Invariants
namespace LeanVerify
theorem vaulta_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : vaultaMint st amt val = none := by
  simp [vaultaMint, hLock]

theorem vaulta_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * vaultaUnitCostWei) : vaultaMint st amt val = none := by
  unfold vaultaMint
  simp [Nat.not_le_of_lt hUnder]

theorem vaulta_zero_owner_rejected (st : ContractState) :
    vaultaAcceptOwner st 0 = none := by
  simp [vaultaAcceptOwner]
end LeanVerify
