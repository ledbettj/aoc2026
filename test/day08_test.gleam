import day08
import gleam/int
import gleam/list

pub fn p1_example_test() {
  assert day08.generate("abcde", 60, 8) == "dceacbed"
}

pub fn seed_only_test() {
  // no extension needed: the password is just the start of the seed
  assert day08.generate("abcde", 1, 5) == "abcde"
}

pub fn steps_test() {
  // the string after each step, from the walkthrough
  let full =
    "abcdeacbedccaedebcaecdebcaaccdebcdeaccdebbedeaccdeacbedeaccdceacbedeacc"
  let examples = [
    #(6, "abcdea"),
    #(8, "abcdeacb"),
    #(11, "abcdeacbedc"),
    #(15, "abcdeacbedccaed"),
    #(71, full),
  ]

  use #(length, expected) <- list.each(examples)
  assert day08.generate("abcde", 1, length) == expected
}

pub fn p1_answer_test() {
  assert day08.generate("spwrnjck", 1680, 16) == "cjnrskcjnpwnrwcj"
}

pub fn p2_example_test() {
  assert day08.generate_p2("abcde", 100_000_000_000_060, 8) == "edebcaac"
}

pub fn p2_matches_p1_example_test() {
  assert day08.generate_p2("abcde", 60, 8) == "dceacbed"
}

pub fn fast_matches_slow_test() {
  use _, start <- int.range(from: 1, to: 201, with: Nil)
  assert day08.generate_p2("abcde", start, 1)
    == day08.generate("abcde", start, 1)
}

pub fn p2_answer_test() {
  assert day08.generate_p2("spwrnjck", 100_000_000_000_000 + 1680, 16)
    == "npwsknjnpwskcjrn"
}
