import LeanVerify.Correctness
namespace LeanVerify
def delphiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (delphiMint delphiInit 2 (2 * delphiUnitCostWei)).isSome = true := by decide
example : delphiMint { delphiInit with locked := 2 } 1 delphiUnitCostWei = none := by decide
example : delphiAcceptOwner delphiInit 0 = none := by decide
end LeanVerify
