% Machine-checked lemmas for dancegrid: each lemma(Name, In, Out) must hold
% for every io(In, Out) pair (see PROOF.md).

lemma_name(manhattan_bound).
lemma_name(parity).
lemma_name(visited_bound).
lemma_name(displacement_by_counts).

lemma(manhattan_bound, Ms, at(X, Y)-_) :- length(Ms, N), abs(X) + abs(Y) =< N.
lemma(parity, Ms, at(X, Y)-_) :- length(Ms, N), (X + Y + N) mod 2 =:= 0.
lemma(visited_bound, Ms, _-C) :- length(Ms, N), C >= 1, C =< N + 1.
lemma(displacement_by_counts, Ms, at(X, Y)-_) :- cnt(e, Ms, E), cnt(w, Ms, W), cnt(n, Ms, No), cnt(s, Ms, S), X =:= E - W, Y =:= No - S.
cnt(D, Ms, K) :- aggregate_all(count, member(D, Ms), K).
