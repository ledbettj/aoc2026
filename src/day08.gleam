import gleam/bool
import gleam/int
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

fn step_for_target(target: Int, guess: Int) -> Int {
  case guess * { guess + 1 } / 2 > target {
    True -> guess
    False -> step_for_target(target, guess + 1)
  }
}

fn letter_at(seed: String, x: Int) -> String {
  let len = string.length(seed)

  use <- bool.lazy_guard(when: x < len, return: fn() {
    string.slice(seed, x, 1)
  })
  let n = step_for_target(x - len, 1)
  let offset = x - { len + { n - 1 } * n / 2 }
  let copy_from = 2 * n - 2 - offset
  letter_at(seed, copy_from)
}

pub fn generate_p2(input: String, start: Int, length: Int) -> String {
  // source window: (n-1)...2*(n-1) [reversed!]
  // target window: seed length + (n-1)n/2 ... that + n
  int.range(
    from: start - 1,
    to: start - 1 + length,
    with: "",
    run: fn(output, x) { string.append(output, letter_at(input, x)) },
  )
}
