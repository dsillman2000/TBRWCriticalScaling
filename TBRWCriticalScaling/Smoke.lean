module

public import EJP.P25_EJP1460.Defs
public import EJP.P25_EJP1460.UrnSpectral
public import EJP.P25_EJP1460.UrnProcess
public import EJP.P25_EJP1460.Question1_5
meta import EJP.P25_EJP1460.Defs
meta import EJP.P25_EJP1460.UrnSpectral
meta import EJP.P25_EJP1460.UrnProcess

public section

namespace TBRWCriticalScaling.Smoke

/-!
# Smoke checks for TBRWCriticalScaling

Computable/numerical sanity checks against the TBRW and urn definitions, plus compile-time
checks of the two proved headline theorems and their axiom sets.
-/

/-- Critical bias `ρ_c = 1 + 2 * mean` on rational test values. -/
def criticalBias (mean : ℚ) : ℚ := 1 + 2 * mean

#check @EJP.P25_EJP1460.initialState
#check @EJP.P25_EJP1460.grow
#check @EJP.P25_EJP1460.movePMF
#check @EJP.P25_EJP1460.stepPMF
#check @EJP.P25_EJP1460.initialUrn
#check @EJP.P25_EJP1460.addColors
#check @EJP.P25_EJP1460.urnStepPMF

#eval EJP.P25_EJP1460.walkerDepth EJP.P25_EJP1460.initialState
#eval EJP.P25_EJP1460.treeHeight EJP.P25_EJP1460.initialState
#eval EJP.P25_EJP1460.walkerDepth (EJP.P25_EJP1460.grow EJP.P25_EJP1460.initialState 3)
#eval EJP.P25_EJP1460.treeHeight (EJP.P25_EJP1460.grow EJP.P25_EJP1460.initialState 3)
#eval (EJP.P25_EJP1460.walkerChildren (EJP.P25_EJP1460.grow EJP.P25_EJP1460.initialState 3)).card
#eval (EJP.P25_EJP1460.initialUrn).colors
#eval (EJP.P25_EJP1460.addColors 4 EJP.P25_EJP1460.initialUrn).colors
#eval criticalBias 0
#eval criticalBias 1
#eval criticalBias (5 / 2)

#check @EJP.P25_EJP1460.leafMean_pure_one
#check @EJP.P25_EJP1460.tbrwTrajectory_ae_heightLogRatio_upper
#check @EJP.P25_EJP1460.tbrwTrajectory_tendsto_measureReal_depthLogRatio_lower
#check @EJP.P25_EJP1460.tbrwTrajectory_tendsto_measureReal_depthLogRatio_upper
#check @EJP.P25_EJP1460.question_1_5_tree_height_proved
#check @EJP.P25_EJP1460.question_1_5_walker_depth_proved

#print axioms EJP.P25_EJP1460.question_1_5_tree_height_proved
#print axioms EJP.P25_EJP1460.question_1_5_walker_depth_proved

end TBRWCriticalScaling.Smoke
