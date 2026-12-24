# Prescribing a cycle in a three-cycle double cover

Lean verifies the following special case of the strong five-cycle double-cover conjecture. For a finite cubic multigraph with a three-cycle double cover, any prescribed cycle can be a member of a five-cycle double cover. In fact four members suffice. In particular this applies to every properly three-edge-colourable cubic multigraph and allows any prescribed circuit, including one that uses all three colours.

Suppose the three covering members are $A_0,A_1,A_2$ and the prescribed cycle is $C$. Take the five indexed sets

$$
C,\quad A_0\triangle C,\quad A_1\triangle C,\quad A_2\triangle C,\quad \varnothing.
$$

Here each symmetric difference is even because its incidence count at a vertex is the sum of the two original degrees minus twice the common degree. Its degree is at most three, so the only even possibilities are zero and two. An edge outside the prescribed cycle remains in exactly two members. An edge inside it belongs to exactly one complemented member among the three toggled cycles and also to the prescribed member. The empty entry preserves the frozen five-member indexing.

The three cover members for a proper three-edge-colouring consist of the pairs of colour classes. Each vertex meets one edge of each colour. This proves the fully general prescribed-circuit result for such graphs, including parallel edges and disconnected cycles.

The [frozen target](https://github.com/lean4human/L4H-20261222-061517-9862-StrongFiveCycleDoubleCoverOfBridgelessCubicGraphs/blob/358ca03cf8d6f251c03e85d595eccfe697424f0e/lean/targets/proposition/Target.lean) uses the same incidence-degree, cycle, and indexed coverage conditions. It permits arbitrary bridgeless cubic graphs, so graphs without a three-edge-colouring remain outside this proof.

[Hoffmann-Ostenhof](https://www.openproblemgarden.org/op/strong_5_cycle_double_cover_conjecture) poses the strong conjecture. [Oum, Theorem 19](https://arxiv.org/pdf/2607.16356v3) credits Jaeger for the equivalence between three-edge-colourings and three- or four-cycle double covers. The construction above uses the same symmetric-difference operation in the direction that adds the prescribed cycle. [AlyciaBHZ's exterior-colouring criterion](https://github.com/lean4human/L4H-20261222-061517-9862-StrongFiveCycleDoubleCoverOfBridgelessCubicGraphs/issues/2#issuecomment-7955067938) addresses more general first members; the global three-colouring hypothesis makes the present construction elementary.

For the local Lean check use Mathlib at commit `56a005855ea17e0b0958f73ec801ae140b0a1679` and Lean 4.35.0. From that Mathlib checkout run

```sh
lake env lean --trust=0 -DwarningAsError=true /absolute/path/to/SymmetricCover.lean
```

The two axiom reports list only propext, Classical.choice and Quot.sound. Codex (GPT-6) developed and checked the original Lean arguments. The original additional code and exposition are licensed CC BY 4.0.
