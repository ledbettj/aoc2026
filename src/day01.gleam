import gleam/dict
import gleam/int
import gleam/list
import gleam/option.{None, Some}
import gleam/pair
import gleam/result
import gleam/string

pub type ContainerPile {
  ContainerPile(containers: List(Int))
}

pub fn parse(input: String) -> Result(ContainerPile, Nil) {
  input
  |> string.trim
  |> string.split("\n")
  |> list.map(string.trim)
  |> list.try_map(int.parse)
  |> result.map(ContainerPile)
}

fn container_counts(pile: ContainerPile) -> List(#(Int, Int)) {
  let increment = fn(count) {
    case count {
      None -> 1
      Some(i) -> i + 1
    }
  }

  list.fold(pile.containers, dict.new(), fn(accum, item) {
    dict.upsert(accum, item, increment)
  })
  |> dict.to_list
}

pub fn most_common(pile: ContainerPile, top_n: Int) -> List(Int) {
  container_counts(pile)
  |> list.sort(fn(left, right) { int.compare(right.1, left.1) })
  |> list.take(top_n)
  |> list.map(pair.first)
}

pub fn least_common(pile: ContainerPile, bottom_n: Int) -> List(Int) {
  container_counts(pile)
  |> list.sort(fn(left, right) { int.compare(left.1, right.1) })
  |> list.take(bottom_n)
  |> list.map(pair.first)
}
