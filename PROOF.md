# Proof: dancegrid

## Specification

`run(Ms, at(X,Y)-C)`: (X, Y) is the sum of the unit steps of Ms starting from (0,0), and C is the number of distinct lattice points visited, including (0,0).

## Proof

**Correctness.** foldl threads the position and the list of visited points. By induction on Ms, the position is the sum of the deltas and every intermediate point is recorded. `sort/2` removes duplicates, so C counts the distinct points.

**Theorems.** The final position is the vector sum (#e − #w, #n − #s), because addition is commutative. Each step moves Manhattan distance 1, so |X| + |Y| ≤ N. Each step changes X+Y by ±1, so X + Y ≡ N (mod 2), which is the parity lemma. At most N+1 points are visited.

**Determinism.** `delta/3` is a function, and foldl gives one answer.

## Lemmas (machine-checked on all 200 pairs)

- `manhattan_bound`
- `parity`
- `visited_bound`
- `displacement_by_counts`

## Mechanical evidence

1. `run_tests.pl` checks that `run/2` gives exactly one answer for each of the 200 inputs, and that it equals the expected output. The expected outputs were computed from an independent reference specification, not from this code.
2. Every lemma above holds on all 200 pairs.
3. The runner prints `PROVED` only if both checks pass.
