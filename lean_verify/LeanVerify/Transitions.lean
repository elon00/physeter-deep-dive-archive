import LeanVerify.State
namespace LeanVerify
def physeter_deep_dive_archiveMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * physeter_deep_dive_archiveUnitCostWei then none
  else if st.totalSupply + amount > physeter_deep_dive_archiveMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def physeter_deep_dive_archiveAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
