# dancegrid

Dance-floor step tracker

Follows a dancer's steps (n, s, e, w) from the centre of the floor. It reports the final position and how many distinct squares the dancer covered, including the start.

Based on: DanceStudio (LucianOS suite), VisSim

## Usage

```prolog
?- consult('dancegrid.pl').

?- run([], Out).
Out = at(0,0)-1.

?- run([n], Out).
Out = at(0,1)-2.

?- run([n,s], Out).
Out = at(0,0)-2.

```

## Tests and proof

```
swipl run_tests.pl
```

Runs the 200 input/output pairs in `io.pl`, checking that each answer is correct and is the only answer, then checks the lemmas in `lemmas.pl` on every pair. See `PROOF.md` for the correctness and termination proof.

## Files

- `dancegrid.pl` — the program (`run/2` is the entry point)
- `io.pl` — 200 input/output pairs
- `lemmas.pl` — machine-checked lemmas
- `run_tests.pl` — test and lemma runner
- `PROOF.md` — proof of correctness and termination
