import day_01
import gleam/int
import gleam/io

pub fn main() -> Int {
  "./day1/test.txt"
  |> day_01.day_01(day_01.Part1)
  |> int.to_string()
  |> io.println()
  "./day1/prod.txt"
  |> day_01.day_01(day_01.Part1)
  |> int.to_string()
  |> io.println()
  "./day1/test.txt"
  |> day_01.day_01(day_01.Part2)
  |> int.to_string()
  |> io.println()
  "./day1/prod.txt"
  |> day_01.day_01(day_01.Part2)
  |> int.to_string()
  |> io.println()
  0
}
