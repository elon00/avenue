import LeanVerify.Invariants
namespace LeanVerify
theorem avenue_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : avenueMint st amt val = none := by
  simp [avenueMint, hLock]

theorem avenue_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * avenueUnitCostWei) : avenueMint st amt val = none := by
  unfold avenueMint
  simp [Nat.not_le_of_lt hUnder]

theorem avenue_zero_owner_rejected (st : ContractState) :
    avenueAcceptOwner st 0 = none := by
  simp [avenueAcceptOwner]
end LeanVerify
