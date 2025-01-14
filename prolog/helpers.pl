% Solution script for part a) of the coursework.

% This predicate returns the unique set of all rows
all_rows(Rs) :-
    setof(Row, Col^input_colour(Row, Col, _), Rs).

% This predicate returns the unique set of all columns
all_cols(Cs) :-
    setof(Col, Row^input_colour(Row, Col, _), Cs).

% checks if there exists a pixel with the given row 
row(R):-
    input_colour(R, _, _).

% checks if there exists a pixel with the given column
col(C):-
    input_colour(_, C, _).

% returns the total number of rows
nrow(NR):-
    setof(R, row(R), Rows),
    length(Rows, NR).

% returns the total number of columns
ncol(NC):-
    setof(C, col(C), Cols),
    length(Cols, NC).

% min(+L, -Min) return smallest element in list L
min([L|Ls], Min):-
    min(Ls, L, Min).

min([], MinAcc, MinAcc).
min([L | Ls], MinAcc, Min):-
    L < MinAcc,
    MinAcc2 is L,
    min(Ls, MinAcc2, Min).

min([L | Ls], MinAcc, Min):-
    L >= MinAcc,
    min(Ls, MinAcc, Min).

% max(+L, -Max) return largest element in list L
max([L|Ls], Max):-
    max(Ls, L, Max).

max([], MaxAcc, MaxAcc).
max([L | Ls], MaxAcc, Max):-
    L > MaxAcc,
    MaxAcc2 is L,
    max(Ls, MaxAcc2, Max).

max([L | Ls], MaxAcc, Max):-
    L =< MaxAcc,
    max(Ls, MaxAcc, Max).

is_on_edge(0, _).
is_on_edge(C, MaxEdge):-
    C is MaxEdge-1.

is_vertical(C1, C2):-
    ncol(NC),
    is_on_edge(C1, NC),
    is_on_edge(C2, NC).

is_horizontal(C1, C2):-
    nrow(NR),
    is_on_edge(C1, NR),
    is_on_edge(C2, NR).

