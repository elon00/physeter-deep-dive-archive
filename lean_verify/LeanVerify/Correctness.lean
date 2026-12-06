import LeanVerify.Security
namespace LeanVerify
theorem physeter_deep_dive_archive_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : physeter_deep_dive_archiveMint st amt val = some st') :
    st'.totalSupply <= physeter_deep_dive_archiveMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold physeter_deep_dive_archiveMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem physeter_deep_dive_archive_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : physeter_deep_dive_archiveMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold physeter_deep_dive_archiveMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
