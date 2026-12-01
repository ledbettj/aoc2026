import day01
import gleam/int
import simplifile

const sample =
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
  let assert Ok(pile) = day01.parse(sample)
  let common = day01.most_common(pile, 3)
  assert int.product(common) == 186_276
}

pub fn p1_solution_test() {
  let assert Ok(input) = simplifile.read("input/day01.input")
  let assert Ok(pile) = day01.parse(input)
  let common = day01.most_common(pile, 3)
  assert int.product(common) == 399_060_480
}

pub fn p2_example_test() {
  let assert Ok(pile) = day01.parse(sample)
  let common = day01.least_common(pile, 3)
  assert int.product(common) == 193_050
}

pub fn p2_solution_test() {
  let assert Ok(input) = simplifile.read("input/day01.input")
  let assert Ok(pile) = day01.parse(input)
  let common = day01.least_common(pile, 3)
  assert int.product(common) == 539_944_710
}
