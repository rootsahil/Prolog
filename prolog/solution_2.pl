% Solution script for the task 'pour' (data/training/d4f3cd78.json)

/*
find_input_colours([(Row1, Col1, Colour1), (Row2, Col2, Colour2)]) :-
    findall((Row, Col, Colour), (input_colour(Row, Col, Colour), Colour \= black), Colours),
    Colours = [(Row1, Col1, Colour1), (Row2, Col2, Colour2)].

output_colour(Row, Col, Colour) :-
    find_input_colours([(Row1, Col1, Colour1), (Row2, Col2, Colour2)]),
    (
        % Horizontal line
        (Row1 = Row2, between(Col1, Col2, Col), Row = Row1, Colour = Colour1);
        (Row1 = Row2, between(Col2, Col1, Col), Row = Row1, Colour = Colour1);
        % Vertical line
        (Col1 = Col2, between(Row1, Row2, Row), Col = Col1, Colour = Colour1);
        (Col1 = Col2, between(Row2, Row1, Row), Col = Col1, Colour = Colour1)
    ).
*/


output_colour(Row, Col, grey) :-
    input_colour(Row, Col, grey).

output_colour(Row, Col, teal) :-
    % if *Row* has only two grey pixels, then the output pixel is teal if its between the grey pixels
    \+ input_colour(Row, Col, grey),
    findall(C, input_colour(Row, C, grey), GreyCols),
    length(GreyCols, 2),
    [C1, C2] = GreyCols,
    between(C1, C2, Col).

is_pouring_liquid(Pos, Midpoint, OutputPoint) :-
    Pos < Midpoint,
    OutputPoint > Pos.

is_pouring_liquid(Pos, Midpoint, OutputPoint) :-
    Pos >= Midpoint,
    OutputPoint < Pos.

output_colour(Row, Col, teal) :-
    % if *Row* has only one grey pixel, then the output pixel is teal if its to the right or left of the grey pixel
    \+ input_colour(Row, Col, grey),
    findall(C, input_colour(Row, C, grey), GreyCols),
    length(GreyCols, 1),
    [C1] = GreyCols,
    ncol(NC),
    is_pouring_liquid(C1, NC / 2, Col).

output_colour(Row, Col, teal) :-
    % if *Col* has only one grey pixel, then the output pixel is teal if its below or above the grey pixel
    \+ input_colour(Row, Col, grey),
    findall(R, input_colour(R, Col, grey), GreyRows),
    length(GreyRows, 1),
    [R1] = GreyRows,
    nrow(NR),
    is_pouring_liquid(R1, NR / 2, Row).

output_colour(_, _, black).
    % outside of the above cases, the output pixel is black

