import LeanVerify.Invariants
namespace LeanVerify
theorem retrieve_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : retrieveMint st amt val = none := by
  simp [retrieveMint, hLock]

theorem retrieve_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * retrieveUnitCostWei) : retrieveMint st amt val = none := by
  unfold retrieveMint
  simp [Nat.not_le_of_lt hUnder]

theorem retrieve_zero_owner_rejected (st : ContractState) :
    retrieveAcceptOwner st 0 = none := by
  simp [retrieveAcceptOwner]
end LeanVerify
