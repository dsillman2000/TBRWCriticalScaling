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

/-- State after attaching one child at the root. -/
def childState : EJP.P25_EJP1460.TBRWState :=
  EJP.P25_EJP1460.grow EJP.P25_EJP1460.initialState 1

/-- State reached by moving the walker onto the root's unique child. -/
def atChildState : EJP.P25_EJP1460.TBRWState :=
  ⟨childState.1, childState.2.1, ⟨1, by decide⟩⟩

/-- Depth-2 tree: the walker sits at vertex `1`, which also has a new child `2`. -/
def depthTwoState : EJP.P25_EJP1460.TBRWState :=
  EJP.P25_EJP1460.grow atChildState 1

/-- The same depth-2 tree with the walker moved to vertex `2`. -/
def atGrandchildState : EJP.P25_EJP1460.TBRWState :=
  ⟨depthTwoState.1, depthTwoState.2.1, ⟨2, by decide⟩⟩

/-- Root state with two children, used for `movePMF` checks. -/
def starState : EJP.P25_EJP1460.TBRWState :=
  EJP.P25_EJP1460.grow EJP.P25_EJP1460.initialState 2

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

-- Depth-2 grow/move checks for `walkerDepth` and `treeHeight`.
#guard EJP.P25_EJP1460.walkerDepth EJP.P25_EJP1460.initialState = 0
#guard EJP.P25_EJP1460.treeHeight EJP.P25_EJP1460.initialState = 0
#guard EJP.P25_EJP1460.walkerDepth depthTwoState = 1
#guard EJP.P25_EJP1460.treeHeight depthTwoState = 2
#guard EJP.P25_EJP1460.walkerDepth atGrandchildState = 2
#guard EJP.P25_EJP1460.treeHeight atGrandchildState = 2
#guard (EJP.P25_EJP1460.walkerChildren starState).card = 2

-- Concrete `leafMean`, `leafSecondMoment`, and `movePMF` sanity checks.
example : EJP.P25_EJP1460.leafMean (PMF.pure 2) = 2 := by
  simp [EJP.P25_EJP1460.leafMean]

example : EJP.P25_EJP1460.leafSecondMoment (PMF.pure 3) = 9 := by
  simp [EJP.P25_EJP1460.leafSecondMoment]
  norm_num

example : 1 + 2 * (EJP.P25_EJP1460.leafMean (PMF.pure 1)).toReal = 3 := by
  simp [EJP.P25_EJP1460.leafMean]
  norm_num

example :
    ((EJP.P25_EJP1460.movePMF 1 starState).toMeasure
      {s' | EJP.P25_EJP1460.walkerDepth starState < EJP.P25_EJP1460.walkerDepth s'}).toReal =
      2 / 3 := by
  rw [EJP.P25_EJP1460.movePMF_upward_eq one_pos,
    show (EJP.P25_EJP1460.walkerChildren starState).card = 2 by decide]
  norm_num

example :
    ((EJP.P25_EJP1460.movePMF 1 EJP.P25_EJP1460.initialState).toMeasure
      {s' | EJP.P25_EJP1460.walkerDepth EJP.P25_EJP1460.initialState <
        EJP.P25_EJP1460.walkerDepth s'}).toReal = 0 := by
  rw [EJP.P25_EJP1460.movePMF_upward_eq one_pos,
    show (EJP.P25_EJP1460.walkerChildren EJP.P25_EJP1460.initialState).card = 0 by decide]
  norm_num

#check @EJP.P25_EJP1460.leafMean_pure_one
#check @EJP.P25_EJP1460.tbrwTrajectory_ae_heightLogRatio_upper
#check @EJP.P25_EJP1460.tbrwTrajectory_tendsto_measureReal_depthLogRatio_lower
#check @EJP.P25_EJP1460.tbrwTrajectory_tendsto_measureReal_depthLogRatio_upper
#check @EJP.P25_EJP1460.question_1_5_tree_height_proved
#check @EJP.P25_EJP1460.question_1_5_walker_depth_proved

#print axioms EJP.P25_EJP1460.question_1_5_tree_height_proved
#print axioms EJP.P25_EJP1460.question_1_5_walker_depth_proved

end TBRWCriticalScaling.Smoke
