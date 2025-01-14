% Check if OutputCol is aligned with a pattern starting from InputCol with spacing Dist
is_multiple_of(OutputCol, InputCol, Dist) :-
    Dist > 0,  % Avoid division by zero
    0 is abs(OutputCol - InputCol) mod Dist.

% Assign alternating colors correctly between two points
new_colour(Column1, Colour1, Column2, Colour2, OutputCol, OutputColour) :-
    Distance is abs(Column2 - Column1),
    Distance > 0,  % Ensure valid distance
    PosDiff is abs(OutputCol - Column1),
    (0 is PosDiff mod (2 * Distance) -> OutputColour = Colour1; OutputColour = Colour2).

% Generate horizontal lines, extending both ways between two colored points
output_colour(Row, Column, Colour) :-
    input_colour(Row, C1, P1),
    input_colour(Row, C2, P2),
    P1 \= black, P2 \= black,
    C1 \= C2,
    between(min(C1, C2), Column, max(C1, C2)),
    new_colour(C1, P1, C2, P2, Column, Colour).

% Generate vertical lines, extending both ways between two colored points
output_colour(Row, Column, Colour) :-
    input_colour(R1, Column, P1),
    input_colour(R2, Column, P2),
    P1 \= black, P2 \= black,
    R1 \= R2,
    between(min(R1, R2), Row, max(R1, R2)),
    new_colour(R1, P1, R2, P2, Row, Colour).

% Default case: unspecified cells are black
output_colour(_, _, black).
