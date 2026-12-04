import LeanVerify.Correctness
namespace LeanVerify
def avenueInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (avenueMint avenueInit 2 (2 * avenueUnitCostWei)).isSome = true := by decide
example : avenueMint { avenueInit with locked := 2 } 1 avenueUnitCostWei = none := by decide
example : avenueAcceptOwner avenueInit 0 = none := by decide
end LeanVerify
