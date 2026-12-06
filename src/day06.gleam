import gleam/dict.{type Dict}
import gleam/float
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

pub type Position =
  #(Int, Int)

pub type Grid =
  Dict(LightId, Position)

fn is_border(c: Connections, id: LightId) -> Bool {
  let assert Ok(neighbors) = dict.get(c, id)

  set.size(neighbors) < 4
}

fn walk_row(
  c: Connections,
  prev: LightId,
  current: LightId,
  remaining: Int,
) -> List(LightId) {
  case remaining {
    1 -> [current]
    _ -> {
      let assert Ok(neighbors) = dict.get(c, current)
      let assert Ok(next) =
        neighbors
        |> set.to_list
        |> list.find(fn(n) { n != prev && is_border(c, n) })

      [current, ..walk_row(c, current, next, remaining - 1)]
    }
  }
}

fn build_rows(
  c: Connections,
  above: List(LightId),
  above2: List(LightId),
  remaining: Int,
) -> List(List(LightId)) {
  case remaining {
    0 -> []
    _ -> {
      let row = next_row(c, above, above2)
      [row, ..build_rows(c, row, above, remaining - 1)]
    }
  }
}

fn next_row(
  c: Connections,
  above: List(LightId),
  above2: List(LightId),
) -> List(LightId) {
  let placed = set.from_list(list.append(above, above2))
  list.map(above, fn(id) {
    let assert Ok(neighbors) = dict.get(c, id)
    let assert [below] =
      neighbors
      |> set.filter(fn(n) { !set.contains(placed, n) })
      |> set.to_list

    below
  })
}

pub fn layout(c: Connections) -> Grid {
  // find a corner
  let assert Ok(#(id, _)) =
    dict.to_list(c)
    |> list.find(fn(pair) { set.size(pair.1) == 2 })

  let assert Ok(n) =
    int.square_root(dict.size(c))
    |> result.map(float.round)

  let row0 = walk_row(c, id, id, n)
  let rows = [row0, ..build_rows(c, row0, [], n - 1)]

  to_grid(rows)
}

fn to_grid(rows: List(List(LightId))) -> Grid {
  list.index_fold(rows, dict.new(), fn(grid, row, r) {
    list.index_fold(row, grid, fn(grid, id, col) {
      dict.insert(grid, id, #(col, r))
    })
  })
}

fn add(a: Position, b: Position) -> Position {
  #(a.0 + b.0, a.1 + b.1)
}

fn sub(a: Position, b: Position) -> Position {
  #(a.0 - b.0, a.1 - b.1)
}

fn scale(a: Position, k: Int) -> Position {
  #(a.0 * k, a.1 * k)
}

fn exact_div(p: Position, k: Int) -> Position {
  let assert True = p.0 % k == 0 && p.1 % k == 0 as "transform isn't integral"
  #(p.0 / k, p.1 / k)
}

pub fn place(
  grid: Grid,
  w1: Position,
  w2: Position,
  w3: Position,
  target: LightId,
) -> Position {
  let assert Ok(g1) = dict.get(grid, 1)
  let assert Ok(g2) = dict.get(grid, 2)
  let assert Ok(g3) = dict.get(grid, 3)
  let assert Ok(gt) = dict.get(grid, target)

  let #(a, b) = sub(g2, g1)
  let #(c, d) = sub(g3, g1)
  let det = a * d - b * c

  let d2 = sub(w2, w1)
  let d3 = sub(w3, w1)

  let u = sub(scale(d2, d), scale(d3, b)) |> exact_div(det)
  let v = sub(scale(d3, a), scale(d2, c)) |> exact_div(det)

  let #(dc, dr) = sub(gt, g1)
  w1 |> add(scale(u, dc)) |> add(scale(v, dr))
}
