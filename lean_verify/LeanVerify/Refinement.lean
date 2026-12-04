import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_icpInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (qmoosa_icpExecute qmoosa_icpInitNode 101 5 true).isSome = true := by decide
example : qmoosa_icpExecute qmoosa_icpInitNode 101 5 false = none := by decide
example : qmoosa_icpExecute { qmoosa_icpInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
