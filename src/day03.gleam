import gleam/dict.{type Dict}
import gleam/list
import gleam/set.{type Set}
import gleam/string

pub type Position =
  #(Int, Int)

pub type Forest =
  Set(Position)

pub fn parse(input: String) -> Forest {
  input
  |> string.trim
  |> string.split("\n")
  |> list.index_fold(set.new(), fn(forest, line, row) {
    line
    |> string.to_graphemes
    |> list.index_fold(forest, fn(f, cell, col) {
      case cell {
        // inverted to store as (x, y) instead of (row, col)
        "#" -> set.insert(f, #(col, row))
        "." -> f
        ch -> panic as { "oh shit bad cell: " <> ch }
      }
    })
  })
}

fn has_square(f: Forest, pos: Position, target: Position) -> Bool {
  let #(px, py) = pos
  let #(tx, _) = target
  let dx = tx - px

  let bottom_left = #(px, py + dx)
  let bottom_right = #(tx, py + dx)

  set.contains(f, bottom_left) && set.contains(f, bottom_right)
}

fn square_count(
  f: Forest,
  by_row: Dict(Int, List(Position)),
  pos: Position,
) -> Int {
  let #(x, y) = pos

  let assert Ok(row) = dict.get(by_row, y)
  row
  |> list.count(fn(target) { target.0 > x && has_square(f, pos, target) })
}

pub fn count_squares(f: Forest) -> Int {
  let by_row = list.group(set.to_list(f), fn(point) { point.1 })

  set.fold(f, 0, fn(count, pos) { count + square_count(f, by_row, pos) })
}

fn has_square_rot(f: Forest, pos: Position, target: Position) -> Bool {
  let #(x, y) = pos
  let #(tx, ty) = target
  let #(dx, dy) = #(tx - x, ty - y)

  set.contains(f, #(x - dy, y + dx)) && set.contains(f, #(tx - dy, ty + dx))
}

fn square_count_rot(f: Forest, pos: Position) -> Int {
  f
  |> set.to_list
  |> list.count(fn(target) { target != pos && has_square_rot(f, pos, target) })
}

pub fn count_squares_rot(f: Forest) -> Int {
  // we counted every square 4 times so divide by 4
  set.fold(f, 0, fn(count, pos) { count + square_count_rot(f, pos) }) / 4
}
