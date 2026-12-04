import gleam/bool
import gleam/list
import gleam/option.{type Option, None, Some}
import gleam/string

pub type Color {
  Red
  Orange
  Yellow
  Green
  Blue
  Violet
}

pub type Barcode =
  List(Option(Color))

fn parse_color(ch: String) -> Result(Option(Color), Nil) {
  case ch {
    "r" -> Ok(Some(Red))
    "o" -> Ok(Some(Orange))
    "y" -> Ok(Some(Yellow))
    "g" -> Ok(Some(Green))
    "b" -> Ok(Some(Blue))
    "v" -> Ok(Some(Violet))
    "?" -> Ok(None)
    _ -> Error(Nil)
  }
}

pub fn parse(input: String) -> Result(Barcode, Nil) {
  input
  |> string.trim
  |> string.to_graphemes
  |> list.try_map(parse_color)
}

pub fn parse_list(input: String) -> Result(List(Barcode), Nil) {
  input
  |> string.trim
  |> string.split("\n")
  |> list.try_map(parse)
}

fn color_merge(left: Barcode, right: Barcode) -> Result(Barcode, Nil) {
  list.zip(left, right)
  |> list.try_map(fn(pair) {
    case pair {
      #(None, r) -> Ok(r)
      #(l, None) -> Ok(l)
      #(Some(l), Some(r)) if l == r -> Ok(Some(l))
      _ -> Error(Nil)
    }
  })
}

pub fn cost_to_print(code: Barcode) -> Int {
  use <- bool.guard(when: list.is_empty(code), return: 0)
  try_cost_to_print_in(code, 1)
}

fn try_cost_to_print_in(code: Barcode, length: Int) -> Int {
  let segments = list.sized_chunk(code, length)
  let assert [first, ..rest] = segments

  case list.try_fold(rest, first, color_merge) {
    Ok(_) -> length
    Error(Nil) -> try_cost_to_print_in(code, length + 1)
  }
}
