% solution_1.pl - Part (b) Solution for Task 1 ('lines')

% Helper predicate to identify non-black input colours
find_input_colours([(Row1, Col1, Colour1), (Row2, Col2, Colour2)]) :-
    findall((Row, Col, Colour), (input_colour(Row, Col, Colour), Colour \= black), Colours),
    Colours = [(Row1, Col1, Colour1), (Row2, Col2, Colour2)].

% Helper to compute the step between two points (-1, 0, 1)
step(A, B, Step) :-
    (A < B -> Step = 1; A > B -> Step = -1; Step = 0).

% Draw lines between two points (handles horizontal, vertical, and diagonal)
output_colour(Row, Col, Colour) :-
    find_input_colours([(Row1, Col1, Colour1), (Row2, Col2, Colour2)]),
    step(Row1, Row2, RowStep),
    step(Col1, Col2, ColStep),
    draw_line(Row1, Col1, RowStep, ColStep, Colour1, Row, Col, Colour).

% Recursive line drawing
draw_line(Row, Col, _, _, Colour, Row, Col, Colour).
draw_line(Row, Col, RowStep, ColStep, Colour, R, C, Colour) :-
    NextRow is Row + RowStep,
    NextCol is Col + ColStep,
    draw_line(NextRow, NextCol, RowStep, ColStep, Colour, R, C, Colour).

% Default to black if no other condition is satisfied
output_colour(_, _, black).