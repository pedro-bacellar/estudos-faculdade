## toplevel commands

`halt.` → close prolog  
`make.` → reload modified files  
`listing.` → list all predicates  
`listing(name/2).` → list specific predicate (arity 2)

---

## facts

### basic syntax

`predicate(atom).` → 1 argument  
`predicate(atom1, atom2).` → 2 arguments  

examples:  
`parent(albert, bob).`  
`likes(alice, pizza).`

---

## rules

### simple rule

`predicate(X) :- another_predicate(X).`

### multiple conditions

`happy(X) :- parent(X, bob), dances(X).`

---

## queries

### finding grandchildren

`parent(albert, X), parent(X, Y).`  

- `X` = child of albert  
- `Y` = grandchild of albert

---

## variables

`_` → anonymous variable (ignore value)  
`X` → normal variable

---

## arithmetic operators

`=:=` → arithmetic equality  
`=/=` → not equal  
`>` `>=` `<` `=<` → comparisons  
`\+` → negation (not)  
`;` → or operator

---

## arithmetic operations

`X is 2**3.` → power (8)  
`X is abs(-8).` → absolute value (8)  
`X is max(10, 5).` → maximum value (10)  
`X is round(10.56).` → round (11)  
`X is truncate(10.56).` → truncate (10)  
`X is floor(10.56).` → floor (10)  
`X is ceiling(10.56).` → ceiling (11)

---

## generators and utilities

`random(0, 10, X).` → random number between 0 and 10  
`between(0, 10, X).` → generate numbers from 0 to 10  
`succ(2, X).` → successor (X = 3)  
`R is X mod Y.` → modulo

---

## debugging

`trace.` → enable step-by-step debug  
`notrace.` → disable debug

---

## lists

### construction and pattern matching

`[albert|[alice, bob]]` → `[albert, alice, bob]`

`[H|T] = [a, b, c].` → `H = a`, `T = [b, c]`  
`[X1,X2,X3,X4|T] = [1,b,c,d].` → `X1=1`, `X2=b`, `X3=c`, `X4=d`  
`[_,X2,_,_|T] = [a,b,c,d].` → `X2=b`, `T=[]`

---

## list operations

`length([1,2,3], X).` → `X = 3`  
`member(a, [a,b,c]).` → `true`  
`reverse([1,2,3,4,5], X).` → `X = [5,4,3,2,1]`  
`append([1,2], [3,4], X).` → `X = [1,2,3,4]`

---

## strings and atoms

`name('a random string', X).` → list of ASCII codes  
`atom_length('atom', X).` → `X = 4`