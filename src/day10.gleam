import gleam/bool
import gleam/dict.{type Dict}
import gleam/int
import gleam/list
import gleam/result
import gleam/set.{type Set}
import gleam/string

pub type Position =
  #(Int, Int)

pub type Cell {
  Path
  Crystal
  Robot
  Shelter
}

pub type Region {
  Region(robots: Set(Position), paths: Set(Position), shelters: Set(Position))
}

fn parse_cell(char: String) -> Result(Cell, Nil) {
  case char {
    "#" -> Ok(Crystal)
    "@" -> Ok(Robot)
    "." -> Ok(Path)
    "S" -> Ok(Shelter)
    _ -> Error(Nil)
  }
}

pub fn parse_region(input: String) -> Result(Region, Nil) {
  let initial = Region(set.new(), set.new(), set.new())

  input
  |> string.trim
  |> string.split("\n")
  |> list.index_map(fn(line, i) { #(i, line) })
  |> list.try_fold(initial, fn(region, pair) {
    let #(y, line) = pair

    line
    |> string.to_graphemes
    |> list.index_map(fn(char, i) { #(i, char) })
    |> list.try_fold(region, fn(r, pair) {
      let #(x, char) = pair
      let pos = #(x, y)
      let Region(robots, paths, shelters) = r

      use cell <- result.try(parse_cell(char))
      case cell {
        Robot ->
          Ok(Region(set.insert(robots, pos), set.insert(paths, pos), shelters))
        Path -> Ok(Region(robots, set.insert(paths, pos), shelters))
        Shelter ->
          Ok(Region(robots, set.insert(paths, pos), set.insert(shelters, pos)))
        Crystal -> Ok(r)
      }
    })
  })
}

pub fn parse_regions(input: String) -> Result(List(Region), Nil) {
  input
  |> string.trim
  |> string.split("\n\n")
  |> list.try_map(parse_region)
}

fn bfs(robot: Position, paths: Set(Position)) -> Dict(Position, Int) {
  explore(dict.from_list([#(robot, 0)]), [robot], paths, 1)
}

fn best_assignment(
  dists: List(Dict(Position, Int)),
  used: Set(Position),
) -> Result(Int, Nil) {
  case dists {
    [] -> Ok(0)
    [d, ..rest] ->
      d
      |> dict.to_list
      |> list.filter_map(fn(pair) {
        let #(shelter, cost) = pair
        use <- bool.guard(when: set.contains(used, shelter), return: Error(Nil))
        best_assignment(rest, set.insert(used, shelter))
        |> result.map(fn(c) { c + cost })
      })
      |> list.reduce(int.min)
  }
}

fn explore(
  dist: Dict(Position, Int),
  frontier: List(Position),
  paths: Set(Position),
  d: Int,
) -> Dict(Position, Int) {
  case frontier {
    [] -> dist
    _ -> {
      let #(dist, next) =
        list.fold(frontier, #(dist, []), fn(acc, pos) {
          let #(x, y) = pos
          [#(x + 1, y), #(x - 1, y), #(x, y + 1), #(x, y - 1)]
          |> list.fold(acc, fn(acc, n) {
            let #(dist, next) = acc
            case set.contains(paths, n) && !dict.has_key(dist, n) {
              True -> #(dict.insert(dist, n, d), [n, ..next])
              False -> acc
            }
          })
        })
      explore(dist, next, paths, d + 1)
    }
  }
}

pub fn solve_p1(r: Region) -> Int {
  let Region(robots, paths, shelters) = r
  let dists =
    robots
    |> set.to_list
    |> list.map(fn(robot) {
      bfs(robot, paths)
      |> dict.filter(fn(pos, _) { set.contains(shelters, pos) })
    })
  let assert Ok(best) = best_assignment(dists, set.new())
  best
}
