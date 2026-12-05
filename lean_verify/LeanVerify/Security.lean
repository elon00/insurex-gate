import LeanVerify.Invariants
namespace LeanVerify
theorem insurex_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : insurex_gateMint st amt val = none := by
  simp [insurex_gateMint, hLock]

theorem insurex_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * insurex_gateUnitCostWei) : insurex_gateMint st amt val = none := by
  unfold insurex_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem insurex_gate_zero_owner_rejected (st : ContractState) :
    insurex_gateAcceptOwner st 0 = none := by
  simp [insurex_gateAcceptOwner]
end LeanVerify
