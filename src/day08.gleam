import gleam/bool
import gleam/string

pub fn generate(input: String, start: Int, length: Int) -> String {
  input
  |> step(start - 1 + length, 1)
  |> string.slice(start - 1, length)
}

fn step(input: String, target: Int, n: Int) -> String {
  use <- bool.guard(when: string.length(input) >= target, return: input)
  string.slice(input, n - 1, n)
  |> string.reverse
  |> string.append(input, _)
  |> step(target, n + 1)
}
