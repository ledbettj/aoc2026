import day09
import simplifile

const small_example =
  "
...#..
......
F...F.
L..7..
......
...#..
"

const small_repaired =
  "
F-7#F7
L.....
F..JF.
L..7..
F.....
L-J#LJ
"

const tiny =
  "
F-7
|#|
L-J
"

const large_example =
  "
..........
.|.F..|...
..|....-..
...L.F-..J
L...#...-.
.....-...|
..7#L..|..
|.........
..||..-.-.
..........
"

const large_repaired =
  "
F7F-.....7
|||F..|L..
..||FJL-..
...LJF-..J
L..7#L..-7
F..JF-.F7|
|F7#L..|||
|||F...JLJ
||||..---7
LJLJL----J
"

pub fn print_time_tiny_test() {
  // already complete, so this tests scoring on its own
  assert day09.print_time(day09.parse(tiny)) == 50_104
}

pub fn repair_small_test() {
  assert day09.repair(day09.parse(small_example)) == day09.parse(small_repaired)
}

pub fn p1_small_test() {
  let board = day09.parse(small_example) |> day09.repair
  assert day09.print_time(board) == 290_521
}

pub fn repair_large_test() {
  assert day09.repair(day09.parse(large_example)) == day09.parse(large_repaired)
}

pub fn p1_large_test() {
  let board = day09.parse(large_example) |> day09.repair
  assert day09.print_time(board) == 1_853_455
}

pub fn p1_answer_test() {
  let assert Ok(input) = simplifile.read("input/day09.input")
  assert day09.parse(input) |> day09.repair |> day09.print_time == 7_875_755_811
}
