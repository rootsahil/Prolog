% Solution script for the task 'lines' (data/training/0a938d79.json)

% Check if OutputCol is a multiple of InputCol with a given distance
is_multiple_of(OutputCol, InputCol, Dist):-
    0 is (OutputCol - InputCol) mod (2 * Dist).

% Determine the new colour based on the columns and their colours
new_colour(Column1, Colour1, Column2, Colour2, OutputCol, Colour):-
    Distance is Column2 - Column1,
    OutputCol >= Column1,
    (is_multiple_of(OutputCol, Column1, Distance), Colour = Colour1;
     is_multiple_of(OutputCol, Column2, Distance), Colour = Colour2).

find_edge_colour_pixels(_, NR, R1, C1, P1, R2, C2, P2, horizontal) :-
    is_on_edge(R1, NR),
    input_colour(R1, C1, P1),
    P1 \= black,
    !,
    is_on_edge(R2, NR),
    input_colour(R2, C2, P2),
    P2 \= black,
    C2 > C1.

find_edge_colour_pixels(NC, _, R1, C1, P1, R2, C2, P2, vertical) :-
    is_on_edge(C1, NC),
    input_colour(R1, C1, P1),
    P1 \= black,
    !,
    is_on_edge(C2, NC),
    input_colour(R2, C2, P2),
    P2 \= black,
    R2 > R1.
    
% Determine the output colour based on the found pixels and their orientation
output_colour(Row, Column, Colour):-
    ncol(NC),
    nrow(NR),
    !,
    find_edge_colour_pixels(NC, NR, R1, C1, P1, R2, C2, P2, Orientation),
    !,
    (Orientation = vertical, new_colour(R1, P1, R2, P2, Row, Colour); 
    Orientation = horizontal, new_colour(C1, P1, C2, P2, Column, Colour)).


