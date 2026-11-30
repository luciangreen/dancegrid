%% dancegrid - Dance-floor step tracker
%% Based on: DanceStudio (LucianOS suite), VisSim
%% Author: Lucian Green, with Claude (Opus 5.5)

run(Moves, at(X, Y)-Count) :-
    foldl(step, Moves, (0-0)-[0-0], (X-Y)-Seen),
    sort(Seen, Distinct), length(Distinct, Count).

step(M, (X0-Y0)-S, (X-Y)-[X-Y|S]) :- delta(M, DX, DY), X is X0 + DX, Y is Y0 + DY.

delta(n, 0, 1). delta(s, 0, -1). delta(e, 1, 0). delta(w, -1, 0).
