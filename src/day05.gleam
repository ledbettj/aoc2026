import gleam/bool
import gleam/int
import gleam/list
import gleam/option.{Some}
import gleam/regexp
import gleam/result
import gleam/set.{type Set}
import gleam/string

pub type Operation {
  Append(String)
  Mult(Int)
  Div(Int)
  Replace(String, String)
  Oct
  Bksp
}

pub type Buttons =
  List(Operation)

pub fn parse(input: String) -> Result(Buttons, Nil) {
  let assert Ok(re) = regexp.from_string("\\[([^\\]]+)\\]")
  regexp.scan(re, input)
  |> list.map(fn(match) {
    let assert [Some(first)] = match.submatches
    first
  })
  |> list.try_map(parse_button)
}

fn parse_button(input: String) -> Result(Operation, Nil) {
  case input {
    "oct" -> Ok(Oct)
    "bksp" -> Ok(Bksp)
    "*" <> n -> int.parse(n) |> result.map(Mult)
    "/" <> n -> int.parse(n) |> result.map(Div)
    n ->
      case string.split_once(n, "->") {
        Ok(#(a, b)) -> Ok(Replace(a, b))
        Error(Nil) -> Ok(Append(n))
      }
  }
}

fn from_digits(s: String) -> Int {
  let assert Ok(n) = int.parse(s) as "Wow this won't fail ever I promise"
  n
}

fn do_operation(op: Operation, state: Int) -> Int {
  case op {
    Append(n) -> from_digits(int.to_string(state) <> n)
    Mult(n) -> state * n
    Div(n) -> state / n
    Replace(a, b) -> from_digits(string.replace(int.to_string(state), a, b))
    Oct -> from_digits(int.to_base8(state))
    Bksp -> state / 10
  }
}

fn press_once(values: List(Int), buttons: Buttons) -> List(Int) {
  values
  |> list.flat_map(fn(value) { list.map(buttons, do_operation(_, value)) })
}

pub fn reachable_in(buttons: Buttons, presses: Int) -> List(Int) {
  use <- bool.guard(when: presses == 0, return: [0])

  reachable_in(buttons, presses - 1)
  |> press_once(buttons)
  |> list.unique
}

pub fn reachable_all(buttons: Buttons) -> Set(Int) {
  do_press_buttons(buttons, set.from_list([0]), set.from_list([0]))
}

fn do_press_buttons(
  buttons: Buttons,
  seen: Set(Int),
  new: Set(Int),
) -> Set(Int) {
  let new_values =
    new
    |> set.to_list
    |> press_once(buttons)
    |> list.filter(fn(value) { !set.contains(seen, value) && value <= 9999 })
    |> set.from_list

  case set.is_empty(new_values) {
    True -> seen
    False -> do_press_buttons(buttons, set.union(seen, new_values), new_values)
  }
}
