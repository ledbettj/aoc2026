import gleam/dict.{type Dict}
import gleam/int
import gleam/list
import gleam/option
import gleam/result
import gleam/set.{type Set}
import gleam/string

pub type LightId =
  Int

pub type Connections =
  Dict(LightId, Set(LightId))

fn parse_line(line: String) -> Result(#(LightId, List(LightId)), Nil) {
  use #(id, rest) <- result.try(string.split_once(line, "-"))
  use id <- result.try(int.parse(id))
  use connections <- result.try(
    string.split(rest, ",")
    |> list.try_map(int.parse),
  )

  Ok(#(id, connections))
}

fn connect(c: Connections, a: LightId, b: LightId) -> Connections {
  let c =
    dict.upsert(c, a, fn(value) {
      value |> option.unwrap(set.new()) |> set.insert(b)
    })

  dict.upsert(c, b, fn(value) {
    value |> option.unwrap(set.new()) |> set.insert(a)
  })
}

fn connect_all(c: Connections, a: LightId, to: List(LightId)) -> Connections {
  list.fold(to, c, fn(c, b) { connect(c, a, b) })
}

pub fn parse(input: String) -> Result(Connections, Nil) {
  input
  |> string.trim
  |> string.split("\n")
  |> list.try_fold(dict.new(), fn(connections, line) {
    use #(id, connects_to) <- result.try(parse_line(line))
    Ok(connect_all(connections, id, connects_to))
  })
}

fn peel_layer(c: Connections) -> Connections {
  let inner = dict.filter(c, fn(_, n) { set.size(n) == 4 })
  let keep = set.from_list(dict.keys(inner))

  dict.map_values(inner, fn(_, n) { set.intersection(n, keep) })
}

pub fn middle(c: Connections) -> LightId {
  case dict.keys(c) {
    [id] -> id
    [] -> panic as "no single middle light (even-sized grid?)"
    _ -> c |> peel_layer |> middle
  }
}
