import day01
import gleam/int
import gleam/list
import simplifile

const p1_sample =
  "57
57
55
57
76
78
57
45
43
78
43
76
43
78
57
45
57
76
43
43
76"

pub fn p1_example_test() {
  let assert Ok(pile) = day01.parse(p1_sample)
  let common = day01.most_common(pile, 3)
  assert list.fold(common, 1, int.multiply) == 186_276
}

pub fn p1_solution_test() {
  let assert Ok(input) = simplifile.read("input/day01.input")
  let assert Ok(pile) = day01.parse(input)
  let common = day01.most_common(pile, 3)
  assert list.fold(common, 1, int.multiply) == 399_060_480
}

pub fn p2_example_test() {
  let assert Ok(pile) = day01.parse(p1_sample)
  let common = day01.least_common(pile, 3)
  assert list.fold(common, 1, int.multiply) == 193_050
}

pub fn p2_solution_test() {
  let assert Ok(input) = simplifile.read("input/day01.input")
  let assert Ok(pile) = day01.parse(input)
  let common = day01.least_common(pile, 3)
  assert list.fold(common, 1, int.multiply) == 539_944_710
}
