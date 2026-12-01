import gleam/dict
import gleam/int
import gleam/list
import gleam/option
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

fn by_frequency(pile: ContainerPile) -> List(Int) {
  list.fold(pile.containers, dict.new(), fn(counts, item) {
    dict.upsert(counts, item, fn(value) { option.unwrap(value, 0) + 1 })
  })
  |> dict.to_list
  |> list.sort(fn(left, right) { int.compare(left.1, right.1) })
  |> list.map(pair.first)
}

pub fn most_common(pile: ContainerPile, top_n: Int) -> List(Int) {
  by_frequency(pile)
  |> list.reverse
  |> list.take(top_n)
}

pub fn least_common(pile: ContainerPile, bottom_n: Int) -> List(Int) {
  by_frequency(pile)
  |> list.take(bottom_n)
}
