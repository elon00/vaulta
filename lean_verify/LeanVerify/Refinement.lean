import LeanVerify.Correctness
namespace LeanVerify
def vaultaInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (vaultaMint vaultaInit 2 (2 * vaultaUnitCostWei)).isSome = true := by decide
example : vaultaMint { vaultaInit with locked := 2 } 1 vaultaUnitCostWei = none := by decide
example : vaultaAcceptOwner vaultaInit 0 = none := by decide
end LeanVerify
