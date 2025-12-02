import gleam/int
import gleam/list
import gleam/option
import gleam/result
import gleam/string
import simplifile

pub type Part {
  Part1
  Part2
}

type Spin {
  Left(Int)
  Right(Int)
}

type State {
  State(value: Int, zeroes: Int)
}

pub fn day_01(file: String, part: Part) -> Int {
  let assert Ok(content) = simplifile.read(from: file)
  let lines = content |> string.split("\n")
  let final_state =
    lines
    |> list.map(fn(line) {
      let rest = string.drop_start(line, 1)
      case string.first(line) {
        Ok("L") ->
          int.parse(rest)
          |> result.map(Left)
          |> result.map(option.Some)
          |> result.unwrap(option.None)
        Ok("R") ->
          int.parse(rest)
          |> result.map(Right)
          |> result.map(option.Some)
          |> result.unwrap(option.None)
        _ -> option.None
      }
    })
    |> list.fold(State(value: 50, zeroes: 0), fn(state, action) {
      case action {
        option.Some(spin) -> turn(state, spin, part)
        _ -> state
      }
    })

  final_state.zeroes
}

fn turn(state: State, spin: Spin, part: Part) -> State {
  let State(value: v, zeroes: old_zeroes) = state
  let sum = {
    let delta = case spin {
      Left(d) -> -1 * d
      Right(d) -> 1 * d
    }
    delta + v
  }
  case part {
    Part1 -> {
      let new_value = sum |> int.modulo(100) |> result.unwrap(0)
      let zeroes = case new_value {
        0 -> 1
        _ -> 0
      }
      State(value: new_value, zeroes: old_zeroes + zeroes)
    }
    Part2 -> {
      let assert option.Some(#(revolutions, new_value)) = div_mod(sum, 100)
      let zeroes = case v != 0 && sum <= 0 {
        True -> 1
        _ -> 0
      }
      State(value: new_value, zeroes: old_zeroes + zeroes + revolutions)
    }
  }
}

fn div_mod(num: Int, divisor: Int) -> option.Option(#(Int, Int)) {
  case int.divide(num, by: divisor) {
    Ok(fac) ->
      case int.modulo(num, by: divisor) {
        Ok(rest) -> option.Some(#(fac |> int.absolute_value, rest))

        _ -> option.None
      }
    _ -> option.None
  }
}
