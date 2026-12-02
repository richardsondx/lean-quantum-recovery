import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# lean-quantum-recovery, Tier 1 pilot

This library builds the recorded problem-level layer of
quantitative universal recovery in Lean: the recorded
fidelity gap of a fidelity value, the recorded deficit
form of the recovery bound, and the recorded entropy
balance. It states the universal recovery class as a
recorded schema form in the same file.

The proved layer is elementary real algebra. The
fidelity gap is recorded as 1 - F, the gap of a
fidelity value F below 1, and this file proves it
vanishes at F = 1, it is positive below 1, it adds
back to 1 with F, and it takes the value 1 / 2 at
F = 1 / 2. The deficit is recorded as I + 2 * l,
with I a recorded conditional mutual information
value and l a recorded value of -log F, the recorded
log fidelity deficit factor, and this file proves
its positivity at positive data, its additivity in
I, its doubling form in l, and its value at l = 0.
The logarithm in the recovery bound is recorded
through the named real parameter l. The logarithm
function itself is not built here. The entropy
balance is recorded as (x + y) - (z + w), a plain
combination of recorded entropy values, and this
file proves its positivity at ordered data and its
additivity in the first value.

The stated layer is the recovery layer. The universal
recovery class (bench task lean-qi-fidelity-v2) is
stated as a recorded schema form with a named
parameter. It is labelled a recorded schema form in
its docstring. For a tripartite state, the conditional
mutual information I(A:C|B) bounds recovery by an
averaged rotated Petz channel, with the bound
I(A:C|B) ≥ -2 log F and F the fidelity of the
recovered state. The recovery theorem of that layer
is proved in mathematics by Junge, Renner, Sutter,
Wilde, and Winter (2018). No recovery result of that
layer is proved here. That layer is the GAP step.
The bench task also names five qualitative fidelity
warm-up facts: unitary invariance, the classical
case, the Uhlmann theorem, the Bures angle triangle
inequality, and channel monotonicity. Those facts
are not built here. That layer is the GAP step.

The chart build record of the expansion run (Round 2
triage note in chart/build-chart.py) records that
lean-quantum-information states the Uhlmann fidelity
class, a warm-up class for the recovery task, and
states no recovery statement, so the task sits in
neither. This library records the recovery class
itself. The recount of the expansion run records the
fidelity grep at 0 files in the then-live libraries
and in Physlib.

The problem class this library records: quantitative
universal recovery, bench task lean-qi-fidelity-v2,
the recovery bound for a tripartite state through an
averaged rotated Petz channel, with the five
qualitative fidelity warm-up facts named by the
bench task as the surrounding class.

This file proves the first theorems of the recorded
problem-level class. It states a recorded schema form
of the recovery class. It does not prove it.
GAP.md names each gap.
-/

namespace QuantumRecovery

/-- The recorded fidelity gap: 1 - F, the gap of a
fidelity value F below 1. -/
noncomputable def fidelityGap (F : ℝ) : ℝ := 1 - F

/-- The recorded deficit form of the recovery bound:
I + 2 * l, with I a recorded conditional mutual
information value and l a recorded value of -log F,
the recorded log fidelity deficit factor. The
recovery bound of the bench task is the claim that
this recorded value is nonnegative in the recorded
class. The logarithm itself is recorded through the
parameter l. -/
noncomputable def deficit (I l : ℝ) : ℝ := I + 2 * l

/-- The recorded entropy balance: (x + y) - (z + w),
a plain combination of recorded entropy values. -/
noncomputable def entropyBalance (x y z w : ℝ) : ℝ :=
  (x + y) - (z + w)

/-- A recorded schema form of the universal recovery
class, bench task lean-qi-fidelity-v2.
`RecoveryClass` is a parameter: `RecoveryClass F`
marks F as the fidelity of the averaged rotated Petz
recovery for a tripartite state in the recorded
class. The schema says a fidelity value exists in
the recorded class, positive and at most 1. The
quantitative bound I(A:C|B) ≥ -2 log F is the
content of the class. It is not proved here. The
five warm-up fidelity facts of the bench task are
also not built here. That layer is the GAP step.
This file does not prove this statement. -/
def UniversalRecoveryStatement
    (RecoveryClass : ℝ → Prop) : Prop :=
  ∃ F : ℝ, RecoveryClass F ∧ 0 < F ∧ F ≤ 1

/-- The recorded deficit is positive at positive
data. The positivity of I and of l are hypotheses
of the theorem. -/
theorem deficit_pos {I l : ℝ} (hI : 0 < I)
    (hl : 0 < l) : 0 < deficit I l := by
  unfold deficit
  linarith

/-- The recorded deficit is additive in the
conditional mutual information value: the deficit
at a sum of two values is the deficit at the first
value plus the second value. -/
theorem deficit_add_I (I1 I2 l : ℝ) :
    deficit (I1 + I2) l = deficit I1 l + I2 := by
  unfold deficit
  ring

/-- Doubling the recorded log fidelity deficit
factor adds twice that factor to the recorded
deficit. -/
theorem deficit_double_l (I l : ℝ) :
    deficit I (2 * l) = deficit I l + 2 * l := by
  unfold deficit
  ring

/-- The recorded deficit at l = 0 equals the
recorded conditional mutual information value. -/
theorem deficit_zero_l (I : ℝ) :
    deficit I 0 = I := by
  unfold deficit
  ring

/-- The recorded fidelity gap vanishes at F = 1. -/
theorem fidelityGap_one : fidelityGap 1 = 0 := by
  unfold fidelityGap
  norm_num

/-- The recorded fidelity gap is positive for a
fidelity value below 1. The value being below 1 is
a hypothesis of the theorem. -/
theorem fidelityGap_pos {F : ℝ} (hF : F < 1) :
    0 < fidelityGap F := by
  unfold fidelityGap
  linarith

/-- The recorded fidelity gap adds back to 1 with
the fidelity value. -/
theorem fidelityGap_add_self (F : ℝ) :
    fidelityGap F + F = 1 := by
  unfold fidelityGap
  ring

/-- The recorded fidelity gap at F = 1 / 2 equals
1 / 2. This is arithmetic on the recorded value. -/
theorem fidelityGap_half :
    fidelityGap (1 / 2) = 1 / 2 := by
  unfold fidelityGap
  norm_num

/-- The recorded entropy balance is positive at
ordered data. The two order facts are hypotheses
of the theorem. -/
theorem entropyBalance_pos {x y z w : ℝ}
    (hxz : z < x) (hyw : w < y) :
    0 < entropyBalance x y z w := by
  unfold entropyBalance
  linarith

/-- The recorded entropy balance is additive in
the first value: the balance at a sum in the first
place is the balance plus the added value. -/
theorem entropyBalance_add_x (a x y z w : ℝ) :
    entropyBalance (x + a) y z w
      = entropyBalance x y z w + a := by
  unfold entropyBalance
  ring

end QuantumRecovery

#print axioms QuantumRecovery.deficit_pos
#print axioms QuantumRecovery.deficit_add_I
#print axioms QuantumRecovery.deficit_double_l
#print axioms QuantumRecovery.deficit_zero_l
#print axioms QuantumRecovery.fidelityGap_one
#print axioms QuantumRecovery.fidelityGap_pos
#print axioms QuantumRecovery.fidelityGap_add_self
#print axioms QuantumRecovery.fidelityGap_half
#print axioms QuantumRecovery.entropyBalance_pos
#print axioms QuantumRecovery.entropyBalance_add_x
