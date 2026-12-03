import day03
import gleam/list
import simplifile

pub fn p1_examples_test() {
  let examples = [
    #(
      "
#...#
.....
.....
.....
#...#
",
      1,
    ),
    #(
      "
.#..#
.....
.....
.#..#
.....
",
      1,
    ),
    #(
      "
.....
.....
.##..
.##..
.....
",
      1,
    ),
    #(
      "
#.###
.##.#
##.##
.#.#.
.##.#
",
      1,
    ),
    #(
      "
#..#
.##.
.##.
#..#
",
      2,
    ),
    #(
      "
#...#
.....
..#.#
.....
#.#.#
",
      2,
    ),
    #(
      "
#...#..
.......
..#...#
.......
#...#..
.......
..#...#
",
      2,
    ),
    #(
      "
.##..
.##.#
.....
#.##.
..##.
",
      2,
    ),
    #(
      "
#.#.#
.....
#.#.#
.....
#.#.#
",
      5,
    ),
    #(
      "
#####
#####
#####
#####
#####
",
      30,
    ),
  ]

  use #(input, answer) <- list.each(examples)
  assert day03.count_squares(day03.parse(input)) == answer
}

pub fn p1_answer_test() {
  let assert Ok(input) = simplifile.read("input/day03.input")
  assert day03.count_squares(day03.parse(input)) == 288
}

pub fn p2_examples_test() {
  let examples = [
    #(
      "
#...#
.....
.....
.....
#...#
",
      1,
    ),
    #(
      "
.#...
....#
.....
#....
...#.
",
      1,
    ),
    #(
      "
..#..
.....
#...#
.....
..#..
",
      1,
    ),
    #(
      "
....#..
.......
#......
.......
......#
.......
..#....
",
      1,
    ),
    #(
      "
#..#..#
.......
.......
#..#..#
.......
.......
#..#..#
",
      6,
    ),
    #(
      "
..#....
....#..
.#....#
...#...
#....#.
..#....
....#..
",
      6,
    ),
    #(
      "
#.###
.##.#
##.##
.#.#.
.##.#
",
      5,
    ),
    #(
      "
#######
#######
#######
#######
#######
#######
#######
",
      196,
    ),
  ]

  use #(input, answer) <- list.each(examples)
  assert day03.count_squares_rot(day03.parse(input)) == answer
}

pub fn p2_answer_test() {
  let assert Ok(input) = simplifile.read("input/day03.input")
  assert day03.count_squares_rot(day03.parse(input)) == 1164
}
