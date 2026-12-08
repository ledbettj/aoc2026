import day08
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
