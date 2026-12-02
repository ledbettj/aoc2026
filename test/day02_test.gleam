import day02
import gleam/list
import gleam/string
import simplifile

pub fn p1_examples_test() {
  let examples = [
    #("obbvb", 16),
    #("roygbv", 11),
    #("vbgyor", 30),
    #("vvvvvv", 35),
  ]

  use #(p, answer) <- list.each(examples)
  let assert Ok(prog) = day02.parse(p)
  assert day02.evaluate(prog, day02.Red) == answer
}

pub fn p1_answer_test() {
  let assert Ok(input) = simplifile.read("input/day02.input")

  let assert Ok(program) = day02.parse(string.trim(input))

  assert day02.evaluate(program, day02.Red) == 3546
}
