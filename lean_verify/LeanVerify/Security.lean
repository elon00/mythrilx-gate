import LeanVerify.Invariants
namespace LeanVerify
theorem mythrilx_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : mythrilx_gateMint st amt val = none := by
  simp [mythrilx_gateMint, hLock]

theorem mythrilx_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * mythrilx_gateUnitCostWei) : mythrilx_gateMint st amt val = none := by
  unfold mythrilx_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem mythrilx_gate_zero_owner_rejected (st : ContractState) :
    mythrilx_gateAcceptOwner st 0 = none := by
  simp [mythrilx_gateAcceptOwner]
end LeanVerify
