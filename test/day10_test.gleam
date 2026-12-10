import day10
import gleam/int
import gleam/list
import simplifile

const region1 =
  "
###################
#@#...#@....#@....#
#.#.#.#.###.#.#####
#...#.#.#.#.#.#...#
#.#####.#.#.#.#.#.#
#....S#...#S#...#S#
###################
"

const region2 =
  "
#########################
#@..#.#@....#@..#.#@....#
#.###.#.#####.#.#.#####.#
#.....#.#...#.#.#.#.#...#
#####.#.#.###.###.#.#.###
#....S#....S#....S#....S#
#########################
"

const region3 =
  "
#########################
#@..#...#@....#.#@......#
#.#.#.#.#.#####.#.#.#####
#.#...#.#.#.....#.#.....#
#.#######.#.###.#.#####.#
#...#...#.#...#.#.#...#.#
#.#.#.###.###.#.#.###.#.#
#.#....S#.....#S#...#..S#
#########################
"

pub fn region_examples_test() {
  let examples = [#(region1, 28), #(region2, 36), #(region3, 48)]

  use #(input, answer) <- list.each(examples)
  let assert Ok(region) = day10.parse_region(input)
  assert day10.solve_p1(region) == answer
}

pub fn p1_example_test() {
  let input = region1 <> "\n" <> region2 <> "\n" <> region3
  let assert Ok(regions) = day10.parse_regions(input)
  assert regions |> list.map(day10.solve_p1) |> int.product == 48_384
}

pub fn p1_answer_test() {
  let assert Ok(input) = simplifile.read("input/day10.input")
  let assert Ok(regions) = day10.parse_regions(input)
  assert regions |> list.map(day10.solve_p1) |> int.product == 36_443_889_664
}
