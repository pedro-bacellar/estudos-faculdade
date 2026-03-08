% ===== MATH =====
double_digit(X, Y) :-
    Y is X * 2.

is_even(X) :-
    Y is X//2,
    X =:= 2*Y.

% ===== INPUT =====
say_hi :-
    format('What is your name? ~n'),
    read(X),
    format('Hi ~w!~n', [X]).

% ===== COUNTERS =====
count_to_ten(10) :-
    write(10), nl.

count_to_ten(X) :-
    write(X), nl,
    Y is X + 1,
    count_to_ten(Y).

count_down(0) :-
    write(0), nl.

count_down(X) :-
    write(X), nl,
    Y is X - 1,
    count_down(Y).

count_down_to(Low, High) :-
    between(Low, High, Y),
    Z is High - Y,
    write(Z), nl.

count_up_to(Low, High) :-
    between(Low, High, Y),
    Z is Y + Low,
    write(Z), nl.

% ===== LOOP =====
guess_num :- 
    loop(start).

loop(15) :- 
    write('You guessed it!'), nl.

loop(X) :-
    X \= 15,
    write('Guess the number: '), nl,
    read(Guess),
    format('~w is not it.~n~n', [Guess]),
    loop(Guess).

% ===== LISTS =====
write_list([]).

write_list([Head|Tail]) :-
    write(Head), nl,
    write_list(Tail).

sum_list([], 0).

sum_list([H|T], S) :-
    sum_list(T, ST),
    S is H + ST.
