import LeanVerify.Invariants
namespace LeanVerify
theorem physeter_deep_dive_archive_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : physeter_deep_dive_archiveMint st amt val = none := by
  simp [physeter_deep_dive_archiveMint, hLock]

theorem physeter_deep_dive_archive_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * physeter_deep_dive_archiveUnitCostWei) : physeter_deep_dive_archiveMint st amt val = none := by
  unfold physeter_deep_dive_archiveMint
  simp [Nat.not_le_of_lt hUnder]

theorem physeter_deep_dive_archive_zero_owner_rejected (st : ContractState) :
    physeter_deep_dive_archiveAcceptOwner st 0 = none := by
  simp [physeter_deep_dive_archiveAcceptOwner]
end LeanVerify
