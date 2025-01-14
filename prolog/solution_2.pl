find_input_colours([(Row1, Col1, Colour1), (Row2, Col2, Colour2)]) :-
    findall((Row, Col, Colour), (input_colour(Row, Col, Colour), Colour \= black), Colours),
    Colours = [(Row1, Col1, Colour1), (Row2, Col2, Colour2)].

% Flood fill propagation from a starting point
propagate(Row, Col, Colour) :-
    input_colour(Row, Col, black),
    assertz(input_colour(Row, Col, Colour)),
    NextRow is Row + 1, propagate(NextRow, Col, Colour);
    PrevRow is Row - 1, propagate(PrevRow, Col, Colour);
    NextCol is Col + 1, propagate(Row, NextCol, Colour);
    PrevCol is Col - 1, propagate(Row, PrevCol, Colour).

% Main predicate for colour propagation
output_colour(Row, Col, Colour) :-
    find_input_colours([(Row1, Col1, Colour1), (Row2, Col2, Colour2)]),
    (propagate(Row1, Col1, Colour1);
     propagate(Row2, Col2, Colour2)),
    input_colour(Row, Col, Colour).

% Default to black if no propagation applies
output_colour(_, _, black).
