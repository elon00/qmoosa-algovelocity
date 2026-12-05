import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_algovelocityInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (qmoosa_algovelocityExecute qmoosa_algovelocityInitNode 101 5 true).isSome = true := by decide
example : qmoosa_algovelocityExecute qmoosa_algovelocityInitNode 101 5 false = none := by decide
example : qmoosa_algovelocityExecute { qmoosa_algovelocityInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
