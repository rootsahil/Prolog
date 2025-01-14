find_input_colours([(Row1, Col1, Colour1), (Row2, Col2, Colour2)]) :-
    findall((Row, Col, Colour), (input_colour(Row, Col, Colour), Colour \= black), Colours),
    Colours = [(Row1, Col1, Colour1), (Row2, Col2, Colour2)].

% Draws horizontal or vertical lines between the two coloured points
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

% Default to black if no other condition is satisfied
output_colour(_, _, black).