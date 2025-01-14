% solution_2.pl - Part (c) Solution for Task 2 ('pour')

% Identify the non-black coloured cells
find_input_colours(Colours) :-
    findall((Row, Col, Colour), (input_colour(Row, Col, Colour), Colour \= black), Colours).

% Check if a cell is within grid bounds
within_bounds(Row, Col) :-
    nrow(NR), ncol(NC),
    Row >= 0, Row < NR,
    Col >= 0, Col < NC.

% Flood fill without modifying the knowledge base
propagate(Row, Col, Colour, Visited) :-
    within_bounds(Row, Col),
    \+ member((Row, Col), Visited),
    input_colour(Row, Col, black),
    NewVisited = [(Row, Col) | Visited],
    (
        propagate(Row+1, Col, Colour, NewVisited);
        propagate(Row-1, Col, Colour, NewVisited);
        propagate(Row, Col+1, Colour, NewVisited);
        propagate(Row, Col-1, Colour, NewVisited)
    ).

% Main predicate for colour propagation
output_colour(Row, Col, Colour) :-
    find_input_colours([(Row1, Col1, Colour1), (Row2, Col2, Colour2)]),
    (propagate(Row1, Col1, Colour1, []), input_colour(Row, Col, Colour1);
     propagate(Row2, Col2, Colour2, []), input_colour(Row, Col, Colour2)).

% Default to black if no propagation applies
output_colour(_, _, black).