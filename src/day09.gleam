import gleam/dict.{type Dict}
import gleam/list
import gleam/string

pub type Trace {
  Obstruction
  Damaged
  Vertical
  Horizontal
  BelowRight
  BelowLeft
  AboveRight
  AboveLeft
}

pub type Position =
  #(Int, Int)

pub type Board =
  Dict(Position, Trace)

fn parse_trace(v: String) -> Result(Trace, Nil) {
  case v {
    "#" -> Ok(Obstruction)
    "." -> Ok(Damaged)
    "|" -> Ok(Vertical)
    "-" -> Ok(Horizontal)
    "F" -> Ok(BelowRight)
    "7" -> Ok(BelowLeft)
    "L" -> Ok(AboveRight)
    "J" -> Ok(AboveLeft)
    _ -> Error(Nil)
  }
}

pub fn parse(input: String) -> Board {
  input
  |> string.trim
  |> string.split("\n")
  |> list.index_fold(dict.new(), fn(board, line, y) {
    string.to_graphemes(line)
    |> list.index_fold(board, fn(board, value, x) {
      let assert Ok(v) = parse_trace(value)
      dict.insert(board, #(x, y), v)
    })
  })
}

pub fn repair(board: Board) -> Board {
  let next =
    board
    |> dict.filter(fn(_, trace) { trace == Damaged })
    |> dict.keys
    |> list.fold(board, fn(accum, pos) {
      // pos is a damaged cell
      // check if it must connect -- neighbors are filled in
      // check if it cant connect - no neighbors to 2 directions
      // otherwise unchanged
      case fill_in(board, pos) {
        Ok(trace) -> dict.insert(accum, pos, trace)
        Error(Nil) -> accum
      }
    })

  case next == board {
    True -> board
    False -> repair(next)
  }
}

type FillVerdict {
  Must
  Cant
  Unknown
}

fn from_above(t: Result(Trace, Nil)) -> FillVerdict {
  case t {
    Ok(Vertical) | Ok(BelowRight) | Ok(BelowLeft) -> Must
    Ok(Damaged) -> Unknown
    _ -> Cant
  }
}

fn from_below(t: Result(Trace, Nil)) -> FillVerdict {
  case t {
    Ok(Vertical) | Ok(AboveRight) | Ok(AboveLeft) -> Must
    Ok(Damaged) -> Unknown
    _ -> Cant
  }
}

fn from_left(t: Result(Trace, Nil)) -> FillVerdict {
  case t {
    Ok(Horizontal) | Ok(BelowRight) | Ok(AboveRight) -> Must
    Ok(Damaged) -> Unknown
    _ -> Cant
  }
}

fn from_right(t: Result(Trace, Nil)) -> FillVerdict {
  case t {
    Ok(Horizontal) | Ok(BelowLeft) | Ok(AboveLeft) -> Must
    Ok(Damaged) -> Unknown
    _ -> Cant
  }
}

fn fill_in(board: Board, pos: Position) -> Result(Trace, Nil) {
  let #(x, y) = pos
  let up = from_above(dict.get(board, #(x, y - 1)))
  let down = from_below(dict.get(board, #(x, y + 1)))
  let left = from_left(dict.get(board, #(x - 1, y)))
  let right = from_right(dict.get(board, #(x + 1, y)))

  case up, down, left, right {
    // two neighbors must connect
    Must, Must, _, _ -> Ok(Vertical)
    _, _, Must, Must -> Ok(Horizontal)
    _, Must, _, Must -> Ok(BelowRight)
    _, Must, Must, _ -> Ok(BelowLeft)
    Must, _, _, Must -> Ok(AboveRight)
    Must, _, Must, _ -> Ok(AboveLeft)
    // two directions can't connect, so the other two must
    _, _, Cant, Cant -> Ok(Vertical)
    Cant, Cant, _, _ -> Ok(Horizontal)
    Cant, _, Cant, _ -> Ok(BelowRight)
    Cant, _, _, Cant -> Ok(BelowLeft)
    _, Cant, Cant, _ -> Ok(AboveRight)
    _, Cant, _, Cant -> Ok(AboveLeft)
    _, _, _, _ -> Error(Nil)
  }
}

fn base_time(t: Trace) -> Int {
  case t {
    Vertical -> 2
    Horizontal -> 3
    BelowRight -> 5
    BelowLeft -> 7
    AboveRight -> 11
    AboveLeft -> 13
    Obstruction | Damaged -> 0
  }
}

pub fn print_time(board: Board) -> Int {
  dict.fold(board, 0, fn(total, pos, trace) {
    let #(x, y) = pos
    total + base_time(trace) * { 1 + y + 1000 * x }
  })
}














