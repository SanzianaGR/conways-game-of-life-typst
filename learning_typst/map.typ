/*  I want to see how I can loop over the values of an array */

#let board = (
  (0, 1, 0),
  (1, 0, 1),
  (0, 1, 0)
)

#board.map(row => row.map(cell => if cell == 1 { "This is a one" } else { "This is a zero" }).join("\n")).join("\n\n")