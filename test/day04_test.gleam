import day04
import gleam/int
import gleam/list
import gleam/string
import simplifile

pub fn p1_examples_test() {
  let examples = [
    #("rgbrgbrgbr", 3),
    #("?rv", 2),
    #("o??v???y", 5),
    #("??bg?v??", 4),
    #("??b?????", 1),
    #("???", 1),
  ]

  use #(input, answer) <- list.each(examples)
  let assert Ok(code) = day04.parse(input)
  assert day04.cost_to_print(code) == answer
}

pub fn p1_example_total_test() {
  let input =
    "
rgbrgbrgbr
?rv
o??v???y
??bg?v??
??b?????
???
"
  let assert Ok(codes) = day04.parse_list(input)
  assert codes |> list.map(day04.cost_to_print) |> int.sum == 16
}

pub fn p1_answer_test() {
  let assert Ok(input) = simplifile.read("input/day04.input")
  let assert Ok(codes) = day04.parse_list(input)
  assert codes |> list.map(day04.cost_to_print) |> int.sum == 8046
}

pub fn p2_example_test() {
  let input =
    "
rro??
?g
?g???
??r?????
??g?
??
yy?v?o
???v
b?g??
?y??v?or
????r?o
??
?????
?r??v?r
"
  let assert Ok(code) = day04.parse(string.replace(input, "\n", ""))
  assert day04.cost_to_print(code) == 16
}

pub fn p2_answer_test() {
  let assert Ok(input) = simplifile.read("input/day04.input")
  let assert Ok(code) = day04.parse(string.replace(input, "\n", ""))
  assert day04.cost_to_print(code) == 1855
}
