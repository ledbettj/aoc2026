import day07
import simplifile

const example =
  "
A is at 10606,13707
B is +17,-161 from A
C is -91,+60 from D
E is at 10379,13888
G is +0,-0 from H
SHOVEL is between F and C
F is at 9960,13817
D is between E and B
"

pub fn parse_example_test() {
  let assert Ok(_) = day07.parse(example)
}

pub fn resolve_steps_test() {
  let assert Ok(map) = day07.parse(example)
  let assert Ok(#(b, _)) = day07.resolve(map, "B")
  let assert Ok(#(d, _)) = day07.resolve(map, "D")
  let assert Ok(#(c, _)) = day07.resolve(map, "C")
  assert b == #(10_623, 13_546)
  assert d == #(10_501, 13_717)
  assert c == #(10_410, 13_777)
}

pub fn p1_example_test() {
  let assert Ok(map) = day07.parse(example)
  assert day07.locate(map, "SHOVEL") == #(10_185, 13_797)
}

pub fn p1_answer_test() {
  let assert Ok(input) = simplifile.read("input/day07.input")
  let assert Ok(map) = day07.parse(input)
  assert day07.locate(map, "SHOVEL") == #(10_044, 11_358)
}

pub fn p2_answer_test() {
  let assert Ok(input) = simplifile.read("input/day07.input")
  let assert Ok(map) = day07.parse(input)
  let points = day07.resolve_all(map)
  //echo points
}
