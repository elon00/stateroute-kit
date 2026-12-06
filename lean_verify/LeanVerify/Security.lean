import LeanVerify.Invariants
namespace LeanVerify
theorem stateroute_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : stateroute_kitMint st amt val = none := by
  simp [stateroute_kitMint, hLock]

theorem stateroute_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * stateroute_kitUnitCostWei) : stateroute_kitMint st amt val = none := by
  unfold stateroute_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem stateroute_kit_zero_owner_rejected (st : ContractState) :
    stateroute_kitAcceptOwner st 0 = none := by
  simp [stateroute_kitAcceptOwner]
end LeanVerify
