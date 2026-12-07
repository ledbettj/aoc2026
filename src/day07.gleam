import gleam/dict.{type Dict}
import gleam/int
import gleam/list
import gleam/result
import gleam/string

pub type Point =
  #(Int, Int)

pub type Location {
  Absolute(Point)
  Offset(Point, String)
  Between(String, String)
}

pub type Map =
  Dict(String, Location)

fn parse_point(s: String) -> Result(Point, Nil) {
  use #(x, y) <- result.try(string.split_once(s, ","))
  use x <- result.try(int.parse(x))
  use y <- result.try(int.parse(y))
  Ok(#(x, y))
}

fn parse_line(s: String) -> Result(#(String, Location), Nil) {
  case string.split(s, " ") {
    [name, "is", ..rest] ->
      parse_location(rest) |> result.map(fn(loc) { #(name, loc) })
    _ -> Error(Nil)
  }
}

fn parse_location(parts: List(String)) -> Result(Location, Nil) {
  case parts {
    ["at", coords] -> parse_point(coords) |> result.map(Absolute)
    ["between", a, "and", b] -> Ok(Between(a, b))
    [offset, "from", other] ->
      parse_point(offset) |> result.map(Offset(_, other))
    _ -> Error(Nil)
  }
}

pub fn parse(input: String) -> Result(Map, Nil) {
  input
  |> string.trim
  |> string.split("\n")
  |> list.try_fold(dict.new(), fn(map, line) {
    use #(name, loc) <- result.try(parse_line(line))
    Ok(dict.insert(map, name, loc))
  })
}

// p1, all points are valid
pub fn locate(map: Map, name: String) -> Point {
  let assert Ok(#(pos, _)) = resolve(map, name)
  pos
}

fn point_offset(from: Point, offset: Point) -> Point {
  #(from.0 + offset.0, from.1 + offset.1)
}

fn point_between(a: Point, b: Point) -> Point {
  #({ a.0 + b.0 } / 2, { a.1 + b.1 } / 2)
}

pub fn resolve(map: Map, name: String) -> Result(#(Point, Map), Nil) {
  use loc <- result.try(dict.get(map, name))

  case loc {
    Absolute(point) -> Ok(#(point, map))
    Offset(offset, from) -> {
      use #(point, map) <- result.try(resolve(map, from))
      let answer = point_offset(point, offset)
      Ok(#(answer, dict.insert(map, name, Absolute(answer))))
    }
    Between(a, b) -> {
      use #(a, map) <- result.try(resolve(map, a))
      use #(b, map) <- result.try(resolve(map, b))
      let answer = point_between(a, b)
      Ok(#(answer, dict.insert(map, name, Absolute(answer))))
    }
  }
}

pub fn resolve_all(map: Map) -> List(Point) {
  dict.keys(map)
  |> list.fold(map, fn(map, name) {
    case resolve(map, name) {
      Ok(#(_, m)) -> m
      Error(_) -> map
    }
  })
  |> dict.values
  |> list.filter_map(fn(loc) {
    case loc {
      Absolute(p) -> Ok(p)
      _ -> Error(Nil)
    }
  })
}
