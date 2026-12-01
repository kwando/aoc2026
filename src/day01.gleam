import argv
import gleam/dict
import gleam/int
import gleam/io
import gleam/list
import gleam/option
import gleam/pair
import gleam/string
import simplifile

pub fn main() {
  let assert [path, ..] = argv.load().arguments
  let assert Ok(input) = simplifile.read(path)
  let input = parse(input)
  io.println("part1: " <> string.inspect(pt_1(input)))
  io.println("part2: " <> string.inspect(pt_2(input)))
}

pub fn pt_1(input: ParseResult) {
  input
  |> list.sort(fn(a, b) { int.compare(a.1, b.1) })
  |> list.take(3)
  |> list.map(pair.first)
  |> list.fold(1, int.multiply)
}

pub fn pt_2(input: ParseResult) {
  input
  |> list.sort(fn(a, b) { int.compare(b.1, a.1) })
  |> list.take(3)
  |> list.map(pair.first)
  |> list.fold(1, int.multiply)
}

pub type ParseResult =
  List(#(Int, Int))

pub fn parse(input: String) -> ParseResult {
  let assert Ok(values) =
    string.trim(input)
    |> string.split("\n")
    |> list.try_map(int.parse)

  values
  |> list.fold(dict.new(), fn(counts, id) {
    dict.upsert(counts, id, fn(value) { option.unwrap(value, 0) + 1 })
  })
  |> dict.to_list
}
