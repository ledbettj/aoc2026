import gleam/bool
import gleam/dict.{type Dict}
import gleam/list
import gleam/option
import gleam/string

pub type Color {
  Red
  Orange
  Yellow
  Green
  Blue
  Violet
}

fn parse_color(input: String) -> Result(Color, Nil) {
  case input {
    "r" -> Ok(Red)
    "o" -> Ok(Orange)
    "y" -> Ok(Yellow)
    "g" -> Ok(Green)
    "b" -> Ok(Blue)
    "v" -> Ok(Violet)
    _ -> Error(Nil)
  }
}

fn color_value(i: Color) -> Int {
  case i {
    Red -> 0
    Orange -> 1
    Yellow -> 2
    Green -> 3
    Blue -> 4
    Violet -> 5
  }
}

fn prev_color(i: Color) -> Color {
  case i {
    Red -> Violet
    Orange -> Red
    Yellow -> Orange
    Green -> Yellow
    Blue -> Green
    Violet -> Blue
  }
}

fn pick_furthest(from: Color, counts: Dict(Color, Int)) -> Color {
  case dict.has_key(counts, from) {
    True -> from
    False -> pick_furthest(prev_color(from), counts)
  }
}

fn distance(from: Color, to: Color) -> Int {
  let from = color_value(from)
  let to = color_value(to)

  use <- bool.guard(when: from == to, return: 6)
  use <- bool.guard(when: to > from, return: to - from)

  6 - { from - to }
}

pub type Program =
  List(Color)

pub fn parse(input: String) -> Result(Program, Nil) {
  input
  |> string.trim
  |> string.to_graphemes
  |> list.try_map(parse_color)
}

pub fn evaluate(program: Program, start: Color) -> Int {
  let initial_state = #(start, 0)
  let #(_, distance) =
    list.fold(program, initial_state, fn(state, to) {
      let #(from, d) = state
      #(to, d + distance(from, to))
    })

  distance
}

fn build_options(program: Program) -> Dict(Color, Int) {
  let initial = dict.new()

  list.fold(program, initial, fn(counts, color) {
    dict.upsert(counts, color, fn(count) { option.unwrap(count, 0) + 1 })
  })
}

pub fn evaluate_p2(program: Program, start: Color) -> Int {
  let options = build_options(program)

  // here we need to:
  // until the dict is empty
  // pick the instruction that would move the furthest
  // increment our distance
  // decrement that counter in the dict

  evaluate_p2_internal(start, 0, options)
}

fn evaluate_p2_internal(
  current: Color,
  total: Int,
  counts: Dict(Color, Int),
) -> Int {
  use <- bool.guard(when: dict.is_empty(counts), return: total)

  let next = pick_furthest(current, counts)
  let counts = case dict.get(counts, next) {
    Ok(1) -> dict.delete(counts, next)
    Ok(v) -> dict.insert(counts, next, v - 1)
    Error(Nil) -> panic as "oh boy this shouldnt happen"
  }
  // pick next
  // decrement counts
  evaluate_p2_internal(next, total + distance(current, next), counts)
}
