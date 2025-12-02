import day_01
import gleeunit

pub fn main() -> Nil {
  gleeunit.main()
}

pub fn day01_test() {
  assert day_01.day_01("./day1/test.txt", day_01.Part1) == 3
  assert day_01.day_01("./day1/test.txt", day_01.Part2) == 6
}
