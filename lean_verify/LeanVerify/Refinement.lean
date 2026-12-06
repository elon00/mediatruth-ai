import LeanVerify.Correctness
namespace LeanVerify
def mediatruth_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (mediatruth_aiExecute mediatruth_aiInitNode 101 5 true).isSome = true := by decide
example : mediatruth_aiExecute mediatruth_aiInitNode 101 5 false = none := by decide
example : mediatruth_aiExecute { mediatruth_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
