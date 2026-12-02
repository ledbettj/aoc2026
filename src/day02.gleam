import gleam/bool
import gleam/list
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
