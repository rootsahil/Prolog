% Optimized Helper predicate to find non-black input colours
find_input_colours([Colour1, Colour2]) :-
    findall((Row, Col, Colour), (input_colour(Row, Col, Colour), Colour \= black), [Colour1, Colour2]).

% Optimized Helper predicate to get grid dimensions
get_grid_dimensions(MaxRow, MaxCol) :-
    setof(Row, Col^Colour^input_colour(Row, Col, Colour), Rows),
    setof(Col, Row^Colour^input_colour(Row, Col, Colour), Cols),
    last(Rows, MaxRow),
    last(Cols, MaxCol).

% Optimized calculation of the gap between two points
gap((Row1, Col1, _), (Row2, Col2, _), Gap) :-
    Gap is max(abs(Row1 - Row2), abs(Col1 - Col2)).

% Optimized repeated position calculation
repeated_position(Start, Gap, Pos) :-
    Pos is Start + ((Pos - Start) // Gap) * Gap.

% Optimized main predicate to determine the output colour
output_colour(Row, Col, Colour) :-
    find_input_colours([Point1, Point2]),
    gap(Point1, Point2, Gap),
    (
        % Horizontal propagation
        (nth0(0, Point1, Row), nth0(0, Point2, Row) ->
            (
                repeated_position(nth0(1, Point1), Gap, Col), Row = nth0(0, Point1), Colour = nth0(2, Point1);
                repeated_position(nth0(1, Point2), Gap, Col), Row = nth0(0, Point2), Colour = nth0(2, Point2)
            )
        ;
        % Vertical propagation
            (
                repeated_position(nth0(0, Point1), Gap, Row), Col = nth0(1, Point1), Colour = nth0(2, Point1);
                repeated_position(nth0(0, Point2), Gap, Row), Col = nth0(1, Point2), Colour = nth0(2, Point2)
            )
    ).

% Default case if no condition is satisfied
output_colour(_, _, black).
