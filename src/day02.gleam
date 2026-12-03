import argv
import gleam/bit_array
import gleam/dict
import gleam/function
import gleam/int
import gleam/io
import gleam/list
import gleam/string
import pocket_watch
import simplifile
import utils

const full_pattern = <<"roygbv">>

pub fn pt_1(input: ParseResult) {
  count_steps(input, full_pattern, 0, 0)
}

fn count_steps(
  program: BitArray,
  pattern: BitArray,
  steps: Int,
  last_waypoint: Int,
) {
  case program, pattern {
    <<>>, _ -> steps
    _, <<>> -> count_steps(program, full_pattern, steps, last_waypoint)
    <<x, program:bits>>, <<p, _:bits>> if x == p && last_waypoint != steps -> {
      count_steps(program, pattern, steps, steps)
    }
    _, <<_, pattern:bits>> -> {
      count_steps(program, pattern, steps + 1, last_waypoint)
    }
    _, _ -> panic
  }
}

pub fn pt_2(input: ParseResult) {
  let assert Ok(input) =
    input
    |> bit_array.to_string

  let current = "r"

  let left =
    input
    |> string.to_graphemes
    |> utils.frequencies_by(function.identity)

  left
  |> dict.keys
  |> list.map(fn(key) { #(key, distance(current, key, 0)) })
  |> list.sort(fn(a, b) { int.compare(b.1, a.1) })
}

fn distance(x: String, y: String, steps: Int) {
  case x == y {
    True ->
      case steps {
        0 -> 6
        _ -> steps
      }
    False -> {
      distance(x, from_id(prev(to_id(y))), steps + 1)
    }
  }
}

fn prev(int: Int) {
  case int {
    0 -> 5
    x -> x - 1
  }
}

fn next(int: Int) {
  case int {
    5 -> 0
    x -> x + 1
  }
}

fn from_id(value: Int) -> String {
  case value {
    0 -> "r"
    1 -> "o"
    2 -> "y"
    3 -> "g"
    4 -> "b"
    5 -> "v"
    _ -> panic
  }
}

fn to_id(value: String) {
  case value {
    "r" -> 0
    "o" -> 1
    "y" -> 2
    "g" -> 3
    "b" -> 4
    "v" -> 5
    _ -> panic
  }
}

pub type ParseResult =
  BitArray

pub fn parse(input: String) -> ParseResult {
  bit_array.from_string(input |> string.trim)
}

pub fn main() {
  let assert [path, ..] = argv.load().arguments
  let assert Ok(input) = simplifile.read(path)
  use <- pocket_watch.simple("")
  let input = parse(input)
  use <- pocket_watch.simple("")
  io.println("part1: " <> string.inspect(pt_1(input)))
  io.println("part2: " <> string.inspect(pt_2(input)))
}
