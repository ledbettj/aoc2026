import day02
import gleam/list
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

  let assert Ok(program) = day02.parse(input)

  assert day02.evaluate(program, day02.Red) == 3546
}

pub fn p2_examples_test() {
  let examples = [
    #("rybryb", 32),
    #("vrvbvg", 33),
    #("groovyyoyo", 55),
    #("roygbvroygbvroygbv", 103),
  ]

  use #(p, answer) <- list.each(examples)
  let assert Ok(prog) = day02.parse(p)
  assert day02.evaluate_p2(prog, day02.Red) == answer
}

pub fn p2_answer_test() {
  let assert Ok(input) = simplifile.read("input/day02.input")
  let assert Ok(prog) = day02.parse(input)
  assert day02.evaluate_p2(prog, day02.Red) == 5761
}
