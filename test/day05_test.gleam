import day05
import gleam/int
import gleam/list
import gleam/set
import simplifile

fn example_buttons() {
  let assert Ok(buttons) = day05.parse("[9] [*9] [/2] [1->9] [oct] [bksp]")
  buttons
}

fn normalize(xs: List(Int)) -> List(Int) {
  xs |> list.unique |> list.sort(int.compare)
}

pub fn zero_presses_test() {
  assert normalize(day05.reachable_in(example_buttons(), 0)) == [0]
}

pub fn one_press_test() {
  assert normalize(day05.reachable_in(example_buttons(), 1)) == [0, 9]
}

pub fn p1_example_test() {
  let expected = [
    0, 1, 2, 4, 5, 8, 9, 11, 13, 36, 40, 49, 81, 89, 99, 119, 121, 143, 729, 819,
    891, 999,
  ]
  assert normalize(day05.reachable_in(example_buttons(), 3)) == expected
}

pub fn p1_example_sum_test() {
  let total =
    day05.reachable_in(example_buttons(), 3)
    |> list.unique
    |> int.sum
  assert total == 4268
}

pub fn p1_answer_test() {
  let assert Ok(input) = simplifile.read("input/day05.input")
  let assert Ok(buttons) = day05.parse(input)
  assert day05.reachable_in(buttons, 3) |> list.unique |> int.sum == 24_710
}

pub fn p2_example_sum_test() {
  let reached = day05.reachable_all(example_buttons())
  assert reached |> set.to_list |> int.sum == 35_332_647
}

pub fn p2_respects_screen_limit_test() {
  let reached = day05.reachable_all(example_buttons())
  assert set.fold(reached, True, fn(ok, n) { ok && n <= 9999 })
}

pub fn p2_includes_p1_results_test() {
  let reached = day05.reachable_all(example_buttons())
  let p1 = day05.reachable_in(example_buttons(), 3)
  assert list.all(p1, set.contains(reached, _))
}

pub fn p2_answer_test() {
  let assert Ok(input) = simplifile.read("input/day05.input")
  let assert Ok(buttons) = day05.parse(input)
  assert day05.reachable_all(buttons)
    |> set.to_list
    |> int.sum
    == 41_211_994
}
