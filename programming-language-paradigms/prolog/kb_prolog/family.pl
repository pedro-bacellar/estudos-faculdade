% ===== FACTS =====
male(albert).
male(bob).
male(bill).
male(carl).
male(charlie).
male(dan).
male(edward).

female(alice).
female(betsy).
female(diana).

happy(albert).
happy(alice).
happy(bob).
happy(bill).

with_albert(alice).

near_water(bob).

parent(albert, bob).
parent(albert, betsy).
parent(albert, bill).
parent(alice, bob).
parent(alice, betsy).
parent(alice, bill).
parent(bob, carl).
parent(bob, charlie).

% ===== RULES =====
runs(albert) :-
    happy(albert).

dances(alice) :-
    happy(alice),
    with_albert(alice).

does_alice_dance :- 
    dances(alice),
    write('When Alice is happy and with Albert she dances'), nl.

swims(bob) :-
    happy(bob),
    near_water(bob).

get_grandchild(X) :-
    parent(X, Y),
    parent(Y, Z),
    write(Z), nl.

get_grandparent(X) :-
    parent(Y, X),
    parent(Z, Y),
    format('~w is grandparent of ~w~n', [Z, X]).

brother(X, Y) :-
    male(X),
    parent(Z, X),
    parent(Z, Y).

related(X, Y) :-
    parent(X, Y).

related(X, Y) :-
    parent(X, Z),
    related(Z, Y).

% ===== GRADES =====
what_grade(5) :-
    write('Go to kindergarten'), nl.

what_grade(6) :-
    write('Go to 1st Grade'), nl.

what_grade(Other) :-
    Grade is Other - 5,
    format('Go to grade ~w~n', [Grade]).
