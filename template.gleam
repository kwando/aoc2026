import argv
import gleam/io
import gleam/string
import simplifile

pub fn pt_1(input: ParseResult) {
  input
}

pub fn pt_2(input: ParseResult) {
  input
}

pub type ParseResult =
  String

pub fn parse(input: String) -> ParseResult {
  input
}

pub fn main() {
  let assert [path, ..] = argv.load().arguments
  let assert Ok(input) = simplifile.read(path)
  let input = parse(input)
  io.println("part1: " <> string.inspect(pt_1(input)))
  io.println("part2: " <> string.inspect(pt_2(input)))
}
