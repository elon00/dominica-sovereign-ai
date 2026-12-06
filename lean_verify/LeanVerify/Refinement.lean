import LeanVerify.Correctness
namespace LeanVerify
def dominica_sovereign_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (dominica_sovereign_aiExecute dominica_sovereign_aiInitNode 101 5 true).isSome = true := by decide
example : dominica_sovereign_aiExecute dominica_sovereign_aiInitNode 101 5 false = none := by decide
example : dominica_sovereign_aiExecute { dominica_sovereign_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
