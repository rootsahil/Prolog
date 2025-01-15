output_colour(Row, Col, grey) :-
    input_colour(Row, Col, grey), !.

output_colour(Row, Col, teal) :-
    \+ input_colour(Row, Col, grey),
    (   row_pour(Row, Col)
    ;   col_pour(Row, Col)
    ), !.

output_colour(_, _, black).

row_pour(Row, Col) :-
    findall(C, input_colour(Row, C, grey), GreyCols),
    (   GreyCols = [C1, C2], C1 < C2, between(C1, C2, Col)
    ;   GreyCols = [C1], ncol(NC), Midpoint is NC / 2,
        is_pouring_liquid(C1, Midpoint, Col)
    ).

col_pour(Row, Col) :-
    findall(R, input_colour(R, Col, grey), GreyRows),
    GreyRows = [R1],
    nrow(NR), Midpoint is NR / 2,
    is_pouring_liquid(R1, Midpoint, Row).

is_pouring_liquid(Pos, Midpoint, OutputPoint) :-
    (   Pos < Midpoint, OutputPoint > Pos
    ;   Pos >= Midpoint, OutputPoint < Pos
    ).
