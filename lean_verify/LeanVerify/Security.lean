import LeanVerify.Invariants
namespace LeanVerify
theorem grothx_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : grothx_gateMint st amt val = none := by
  simp [grothx_gateMint, hLock]

theorem grothx_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * grothx_gateUnitCostWei) : grothx_gateMint st amt val = none := by
  unfold grothx_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem grothx_gate_zero_owner_rejected (st : ContractState) :
    grothx_gateAcceptOwner st 0 = none := by
  simp [grothx_gateAcceptOwner]
end LeanVerify
