% ===== FACTS =====
male(albert).
male(bob).
male(bill).
male(carl).
male(charlie).
male(dan).
male(edward).
male(lucas).
male(will).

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
parent(carl, will).
parent(charlie, lucas).

% ===== RULES =====

uncle(X, Y) :-
    male(X),
    parent(Z, Y),
    parent(H, X),
    parent(H, Z),
    X \= Z.

ancestor_male(X, Y) :-
    male(X),
    parent(X, Y).

ancestor_male(X, Y) :-
    male(X),
    parent(X, Z),
    ancestor_male(Z, Y).

descendant(X, Y) :-
    parent(Y, X).

descendant(X, Y) :-
    parent(Y, Z),
    descendant(X, Z).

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
    male(Y),
    parent(Z, Y),
    parent(Z, X),
    X \= Y.

related(X, Y) :-
    parent(X, Y).

related(X, Y) :-
    parent(X, Z),
    related(Z, Y).

sibling(X, Y) :-
    parent(Z, X),
    parent(Z, Y),
    X \= Y.

aunt(X, Y) :-
    female(X),
    sibling(X, Z),
    parent(Z, Y).

cousin(X, Y) :-
    parent(H, X),
    parent(Z, Y),
    sibling(H, Z).

% ===== GRADES =====
what_grade(5) :-
    write('Go to kindergarten'), nl.

what_grade(6) :-
    write('Go to 1st Grade'), nl.

what_grade(Other) :-
    Grade is Other - 5,
    format('Go to grade ~w~n', [Grade]).
