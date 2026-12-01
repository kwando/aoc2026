import argv
import gleam/dict
import gleam/function
import gleam/int
import gleam/io
import gleam/list
import gleam/order
import gleam/pair
import gleam/string
import pocket_watch
import simplifile
import utils

pub fn main() {
  use <- pocket_watch.simple("2pt")
  let assert [path, ..] = argv.load().arguments
  let assert Ok(input) = simplifile.read(path)
  let input = parse(input)
  io.println("part1: " <> string.inspect(pt_1(input)))
  io.println("part2: " <> string.inspect(pt_2(input)))
}

pub fn pt_1(input: ParseResult) {
  solve(input, order.reverse(int.compare))
}

pub fn pt_2(input: ParseResult) {
  solve(input, int.compare)
}

fn solve(input: List(#(Int, Int)), compare) {
  input
  |> list.sort(fn(a, b) { compare(b.1, a.1) })
  |> list.take(3)
  |> list.map(pair.first)
  |> int.product
}

pub type ParseResult =
  List(#(Int, Int))

pub fn parse(input: String) -> ParseResult {
  input
  |> utils.list_of_ints("\n")
  |> utils.frequencies_by(function.identity)
  |> dict.to_list
}
