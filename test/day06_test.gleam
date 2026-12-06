import day06
import gleam/dict
import gleam/int
import gleam/list
import gleam/set
import simplifile

const example =
  "
7-8
6-9,8
1-4,6
5-7,6,2
9-2,4
3-1
8-3
"

pub fn example_test() {
  let assert Ok(c) = day06.parse(example)
  assert day06.middle(c) == 6
}

// Builds an n×n grid where light id = row * n + col.
fn grid(n: Int) -> day06.Connections {
  int.range(from: 0, to: n * n, with: dict.new(), run: fn(c, id) {
    let row = id / n
    let col = id % n
    let neighbors =
      [#(row - 1, col), #(row + 1, col), #(row, col - 1), #(row, col + 1)]
      |> list.filter(fn(p) { p.0 >= 0 && p.0 < n && p.1 >= 0 && p.1 < n })
      |> list.map(fn(p) { p.0 * n + p.1 })
      |> set.from_list
    dict.insert(c, id, neighbors)
  })
}

pub fn generated_grids_test() {
  use n <- list.each([1, 3, 5, 7, 9])
  let center = { n / 2 } * n + n / 2
  assert day06.middle(grid(n)) == center
}

pub fn p1_answer_test() {
  let assert Ok(input) = simplifile.read("input/day06.input")
  let assert Ok(c) = day06.parse(input)
  assert day06.middle(c) == 972
}

pub fn p2_example_test() {
  let assert Ok(c) = day06.parse(example)
  let grid = day06.layout(c)
  assert day06.place(grid, #(11, 20), #(10, 22), #(12, 20), 7) == #(12, 22)
}

pub fn p2_answer_test() {
  let assert Ok(input) = simplifile.read("input/day06.input")
  let assert Ok(c) = day06.parse(input)
  assert day06.place(day06.layout(c), #(47, 30), #(29, 59), #(56, 35), 2026)
    == #(36, 53)
}
