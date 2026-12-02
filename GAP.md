# GAP, lean-quantum-recovery

One line per unproved hypothesis. Each line names a paper and a theorem, or the word open.

- G1: The universal recovery theorem, bench task lean-qi-fidelity-v2: for a tripartite state, the conditional mutual information I(A:C|B) bounds recovery by an averaged rotated Petz channel, with I(A:C|B) ≥ -2 log F and F the fidelity of the recovered state. Source: Junge, Renner, Sutter, Wilde, and Winter, Universal recovery maps and approximate sufficiency of quantum relative entropy, Annales Henri Poincaré 19 (2018), for the recovery theorem; Fawzi and Renner, Quantum conditional mutual information and approximate Markov chains, Communications in Mathematical Physics 340 (2015), for the earlier bound. The Lean formalization of the theorem: open (that is the bench task). Status: stated in Lean as a recorded schema form, UniversalRecoveryStatement, with `RecoveryClass` as a parameter, not proved. The recorded deficit form in this file records the bound as the claim deficit ≥ 0. The bound itself is not proved here.
- G2: The singular marginal case of the recovery theorem: the form of the bound and of the recovery channel at a marginal state with a nontrivial kernel, where the rotated Petz construction needs a support restriction or a limiting step. Source: open. Status: not built here. No operator, no support, and no kernel is defined in this file.
- G3: The unitary invariance warm-up fact of the bench task: fidelity is unchanged when the same unitary acts on both states. Source: open in Lean. Status: not built here. No unitary and no state is defined in this file.
- G4: The classical case warm-up fact of the bench task: fidelity for classical distributions takes the Bhattacharyya coefficient form. Source: open in Lean. Status: not built here. No distribution is defined in this file.
- G5: The Uhlmann warm-up fact of the bench task: fidelity equals the largest overlap of purifications of the two states. Source: open in Lean for this library. The quantum information library of this program states the Uhlmann fidelity class as a recorded class. Status: not built here.
- G6: The Bures angle triangle inequality warm-up fact of the bench task: the Bures angle built from fidelity satisfies the triangle inequality. Source: open in Lean. Status: not built here. No angle is defined in this file.
- G7: The channel monotonicity warm-up fact of the bench task: fidelity grows under a quantum channel applied to both states. Source: open in Lean. Status: not built here. No channel is defined in this file.
- G8: The operator layer link: from the recorded values of this file to density operators on Hilbert spaces, partial traces, von Neumann entropy and conditional mutual information as operator quantities, the rotated Petz channel as an operator map, and fidelity as the Uhlmann fidelity of two states. Source: open in Lean. The recorded class is proved in this file. The operator layer is not built here.

## Non-claims

- This library proves recorded algebra in the problem-level class: deficit positivity, additivity in I, the doubling form in l, and the value at l = 0, fidelity gap vanishing at F = 1, positivity below 1, the add-back form, and the value at F = 1 / 2, and entropy balance positivity and additivity in the first value.
- It states the universal recovery class as a recorded schema form. It does not prove it.
- It does not solve the bench task lean-qi-fidelity-v2.
- It does not build a density operator, a partial trace, an entropy operator quantity, a recovery channel, a logarithm, or any of the five warm-up fidelity facts.
