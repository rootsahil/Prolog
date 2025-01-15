% Optimized solution for the 'pour' task

% Precompute grey positions for each row and column
:- dynamic grey_positions/3.

precompute_grey_positions :-
    retractall(grey_positions(_, _, _)),
    nrow(NR), ncol(NC),
    forall(between(1, NR, Row),
           (findall(Col, input_colour(Row, Col, grey), GreyCols),
            assert(grey_positions(row, Row, GreyCols)))),
    forall(between(1, NC, Col),
           (findall(Row, input_colour(Row, Col, grey), GreyRows),
            assert(grey_positions(col, Col, GreyRows)))).

output_colour(Row, Col, Colour) :-
    precompute_grey_positions,
    output_colour_optimized(Row, Col, Colour), !.

output_colour_optimized(Row, Col, grey) :-
    input_colour(Row, Col, grey), !.

output_colour_optimized(Row, Col, teal) :-
    \+ input_colour(Row, Col, grey),
    (   teal_in_row(Row, Col)
    ;   teal_in_col(Row, Col)), !.

output_colour_optimized(_, _, black).

teal_in_row(Row, Col) :-
    grey_positions(row, Row, GreyCols),
    (   GreyCols = [C1, C2], C1 < C2, between(C1, C2, Col)
    ;   GreyCols = [C1], ncol(NC), Midpoint is NC / 2,
        is_pouring_liquid(C1, Midpoint, Col)).

teal_in_col(Row, Col) :-
    grey_positions(col, Col, GreyRows),
    GreyRows = [R1],
    nrow(NR), Midpoint is NR / 2,
    is_pouring_liquid(R1, Midpoint, Row).

is_pouring_liquid(Pos, Midpoint, OutputPoint) :-
    (Pos < Midpoint, OutputPoint > Pos);
    (Pos >= Midpoint, OutputPoint < Pos).
