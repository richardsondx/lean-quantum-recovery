# lean-quantum-recovery

[![Lean](https://github.com/richardsondx/lean-quantum-recovery/actions/workflows/lean.yml/badge.svg)](https://github.com/richardsondx/lean-quantum-recovery/actions/workflows/lean.yml)
[![Lean 4](https://img.shields.io/badge/Lean-v4.36.0-blue)](https://github.com/leanprover/lean4/releases/tag/v4.36.0)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)


Quantitative universal recovery in Lean. The library builds the recorded problem-level layer of the recovery bound: the fidelity gap is recorded as 1 - F, the deficit form of the bound as I + 2 * l with I a recorded conditional mutual information value and l a recorded value of -log F, and the entropy balance as (x + y) - (z + w). It proves deficit positivity, additivity in I, the doubling form in l, and the value at l = 0, fidelity gap vanishing at F = 1, positivity below 1, the add-back form, and the value at F = 1 / 2, and entropy balance positivity and additivity in the first value. It states the universal recovery class as a recorded schema form with a named parameter. The quantitative bound I(A:C|B) ≥ -2 log F for a tripartite state, with F the fidelity of the state recovered by an averaged rotated Petz channel, is the content of the stated class. No recovery result of that layer is proved. Lean checks every theorem.

## Part of Physics in Lean

This project is part of [Physics in Lean](https://github.com/richardsondx/physics-in-lean). Physics in Lean builds the Lean libraries that physics needs. Lean checks every definition in the program.

## Where it sits

| **UPSTREAM** · [Mathlib](https://github.com/leanprover-community/mathlib4) ↑ |
| --- |
| Mathlib gives the base: manifolds, analysis, and algebra. This project builds on that base. |
| **THIS PROJECT** |
| A Tier 1 pilot. It builds on Mathlib v4.36.0. It states its problems at the level of the recorded problem-level class: fidelity gap algebra, deficit algebra, and entropy balance algebra, with the recovery layer as a recorded schema form. The chart build record of the expansion run records that lean-quantum-information states the Uhlmann fidelity class and states no recovery statement. This pilot builds the missing recovery problem-level layer only. The quantum information library of this program is named as background: it holds the recorded fidelity class layer. |
| **ADJACENT** · [Physlib](https://github.com/leanprover-community/physlib) → · [CSLib](https://github.com/leanprover/cslib) → |
| Physlib is the community physics library in Lean. CSLib is the community computer science library in Lean. This project is separate from both. The recount of the expansion run records the fidelity grep at 0 files in the then-live libraries and in Physlib. The quantum information library of this program holds the recorded Uhlmann fidelity class, a warm-up class for the recovery task. This library records the recovery class itself. The two layers are separate. |

## Status

Pilot done. Tier 1, 2 Dec 2026, Wave 3 of the bench expansion.

Audit, 2 Dec 2026: the chart build record of the expansion run (Round 2 triage note in chart/build-chart.py) records that lean-quantum-information states the Uhlmann fidelity class, a warm-up class for the recovery task, and states no recovery statement, so the task sits in neither. This library records the recovery class itself. The recount records the fidelity grep at 0 files in the then-live libraries and in Physlib.

## What Lean has checked

Ten named theorems, all inside the axiom allowlist. Each one depends on exactly these axioms: propext, Classical.choice, Quot.sound.

- `deficit_pos` in [lean/QuantumRecovery.lean](lean/QuantumRecovery.lean): the recorded deficit is positive at positive data. The positivity of I and of l are hypotheses of the theorem.
- `deficit_add_I` in [lean/QuantumRecovery.lean](lean/QuantumRecovery.lean): the recorded deficit is additive in the conditional mutual information value.
- `deficit_double_l` in [lean/QuantumRecovery.lean](lean/QuantumRecovery.lean): doubling the recorded log fidelity deficit factor adds twice that factor to the recorded deficit.
- `deficit_zero_l` in [lean/QuantumRecovery.lean](lean/QuantumRecovery.lean): the recorded deficit at l = 0 equals the recorded conditional mutual information value.
- `fidelityGap_one` in [lean/QuantumRecovery.lean](lean/QuantumRecovery.lean): the recorded fidelity gap vanishes at F = 1.
- `fidelityGap_pos` in [lean/QuantumRecovery.lean](lean/QuantumRecovery.lean): the recorded fidelity gap is positive for a fidelity value below 1.
- `fidelityGap_add_self` in [lean/QuantumRecovery.lean](lean/QuantumRecovery.lean): the recorded fidelity gap adds back to 1 with the fidelity value.
- `fidelityGap_half` in [lean/QuantumRecovery.lean](lean/QuantumRecovery.lean): the recorded fidelity gap at F = 1 / 2 equals 1 / 2.
- `entropyBalance_pos` in [lean/QuantumRecovery.lean](lean/QuantumRecovery.lean): the recorded entropy balance is positive at ordered data. The two order facts are hypotheses of the theorem.
- `entropyBalance_add_x` in [lean/QuantumRecovery.lean](lean/QuantumRecovery.lean): the recorded entropy balance is additive in the first value.

One statement sits in the same file, stated and not proved:

- `UniversalRecoveryStatement`: a recorded schema form of the universal recovery class, bench task lean-qi-fidelity-v2. `RecoveryClass` is a parameter that marks F as the fidelity of the averaged rotated Petz recovery for a tripartite state in the recorded class. The schema says a fidelity value exists in the recorded class, positive and at most 1. The quantitative bound I(A:C|B) ≥ -2 log F is the content of the class.

Lean exits 0, no sorry, no admit.

## What this project covers

- The recorded deficit class: deficit positivity, additivity in I, the doubling form in l, and the value at l = 0.
- The recorded fidelity gap class: vanishing at F = 1, positivity below 1, the add-back form, and the value at F = 1 / 2.
- The recorded entropy balance class: positivity at ordered data and additivity in the first value.
- A recorded schema form, in Lean, of the universal recovery class.

## What this project does not claim

- It does not prove the universal recovery theorem and it does not build a rotated Petz channel or an averaged recovery channel.
- It does not build the five qualitative fidelity warm-up facts of the bench task: unitary invariance, the classical case, the Uhlmann theorem, the Bures angle triangle inequality, and channel monotonicity.
- It does not build density operators, partial traces, or von Neumann entropy.
- It does not rebuild the quantum information library of this program. That library holds the recorded fidelity class layer.

Those items are open. See [GAP.md](GAP.md).

## How to build and check it

Baseline: Lean v4.36.0, Mathlib v4.36.0.

```bash
lake build QuantumRecovery
```

Exit 0, no sorry. The check compiles lean/QuantumRecovery.lean against the pinned Mathlib and prints the axioms.

Every file must pass with exit 0. Every file must have no sorry. Every file may use only three axioms: propext, Classical.choice, and Quot.sound.

## The rules

- Every item needs Lean exit 0, no sorry, and only three axioms: propext, Classical.choice, and Quot.sound.
- A definition with no theorem is a definition. We label a theorem about algebra as algebra.
- We claim no proof unless Lean checks it. Each gap file lists every hypothesis with no Lean proof. For each one, it names the paper and theorem that prove it in mathematics. If no paper proves it, the file says `open`.
- AI tools draft the Lean code. Lean checks every claim. An independent judge pass checks each claim against the files. A human approves each push.

## Prior work

The chart build record of the expansion run records that lean-quantum-information states the Uhlmann fidelity class, a warm-up class for the recovery task, and states no recovery statement. The recount records the fidelity grep at 0 files in the then-live libraries and in Physlib. This project builds the recorded problem-level class and proves its first theorems.

## Citing the project

To cite this library, use:

```bibtex
@misc{lean-quantum-recovery,
  author = {Dackam, Richardson and the Physics in Lean community},
  title = {lean-quantum-recovery: Quantitative universal recovery in Lean},
  year = {2026},
  publisher = {GitHub},
  journal = {GitHub repository},
  howpublished = {\url{https://github.com/richardsondx/lean-quantum-recovery}},
}
```

Cite the hub for the program as a whole. Cite this repo for this library only.

## Author

Richardson Dackam, independent researcher, Toronto, Canada.
LinkedIn: https://linkedin.com/in/richardsondx
X: https://x.com/RichardsonDx

## License

MIT. See LICENSE.
