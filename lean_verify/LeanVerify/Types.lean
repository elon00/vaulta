-- Grounded in vaulta (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def vaultaUnitCostWei : Nat := 1
def vaultaMaxCap : Nat := 10000
def vaultaDecimals : Nat := 9
inductive VaultaErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
