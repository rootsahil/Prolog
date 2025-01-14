% Helper predicate to find non-black input colours
find_input_colours([(Row1, Col1, Colour1), (Row2, Col2, Colour2)]) :-
    findall((Row, Col, Colour), (input_colour(Row, Col, Colour), Colour \= black), Colours),
    Colours = [(Row1, Col1, Colour1), (Row2, Col2, Colour2)].

% Helper predicate to get grid dimensions
get_grid_dimensions(MaxRow, MaxCol) :-
    findall(Row, input_colour(Row, _, _), Rows),
    findall(Col, input_colour(_, Col, _), Cols),
    max_list(Rows, MaxRow),
    max_list(Cols, MaxCol).

% Calculate the gap between two points
gap((Row1, Col1, _), (Row2, Col2, _), Gap) :-
    (Row1 = Row2 -> Gap is abs(Col1 - Col2); Gap is abs(Row1 - Row2)).

% Determine the repeated position based on the gap
repeated_position(Start, Gap, Pos) :-
    Pos is Start + ((Pos - Start) // Gap) * Gap.

% Main predicate to determine the output colour
output_colour(Row, Col, Colour) :-
    find_input_colours([(Row1, Col1, Colour1), (Row2, Col2, Colour2)]),
    get_grid_dimensions(MaxRow, MaxCol),
    gap((Row1, Col1, Colour1), (Row2, Col2, Colour2), Gap),
    (
        % Horizontal propagation
        (Row1 = Row2 ->
            (
                repeated_position(Col1, Gap, Col), Row = Row1, Colour = Colour1;
                repeated_position(Col2, Gap, Col), Row = Row2, Colour = Colour2
            )
        ;
        % Vertical propagation
            (
                repeated_position(Row1, Gap, Row), Col = Col1, Colour = Colour1;
                repeated_position(Row2, Gap, Row), Col = Col2, Colour = Colour2
            )
        )
    ).

% Default case if no condition is satisfied
output_colour(_, _, black).
