import argv
import gleam/int
import gleam/io
import gleam/list
import gleam/set.{type Set}
import gleam/string
import simplifile
import vec2.{type Vec2, in_bounds, translate}

type RotationFunction(state) =
  fn(Int, state, fn(state, Vec2) -> state) -> state

pub fn pt_1(input: ParseResult) {
  count_squares(input, fn(x, acc, callback) { callback(acc, #(0, x)) })
}

fn count_squares(
  input: Set(#(Int, Int)),
  rotation: RotationFunction(Int),
) -> Int {
  let bounds =
    set.fold(input, #(0, 0), fn(acc, pos) {
      #(int.max(acc.0, pos.0), int.max(acc.1, pos.1))
    })

  input
  |> set.fold(0, fn(count, tree) {
    count_squares_loop(tree, input, bounds, 1, count, rotation)
  })
}

fn count_squares_loop(
  top_left: Vec2,
  trees: Set(Vec2),
  bounds: Vec2,
  size: Int,
  count: Int,
  rotation: RotationFunction(Int),
) {
  case size > int.max(bounds.1, bounds.0) {
    True -> count
    False -> {
      count_squares_loop(
        top_left,
        trees,
        bounds,
        size + 1,
        {
          use count, offset <- rotation(size, count)
          let corners = corners(top_left, offset)
          case
            list.all(corners, fn(corner) {
              in_bounds(#(0, 0), bounds, corner) && set.contains(trees, corner)
            })
          {
            True -> count + 1
            False -> count
          }
        },
        rotation,
      )
    }
  }
}

pub fn pt_2(input: ParseResult) {
  count_squares(input, rotations)
}

fn corners(value: Vec2, offset: Vec2) {
  [
    value,
    translate(value, offset),
    translate(value, #(-offset.1, offset.0)),
    translate(value, offset) |> translate(#(-offset.1, offset.0)),
  ]
}

fn rotations(size: Int, initial_state, callback) {
  int.range(0, size, initial_state, fn(acc, index) {
    callback(acc, #(index, size - index))
  })
}

pub type ParseResult =
  Set(#(Int, Int))

pub fn parse(input: String) -> ParseResult {
  parse_loop(input, 0, 0, set.new())
}

fn parse_loop(
  input: String,
  row: Int,
  col: Int,
  trees: Set(Vec2),
) -> Set(Vec2) {
  case input {
    "#" <> rest ->
      parse_loop(rest, row, col + 1, set.insert(trees, #(col, row)))
    "." <> rest -> parse_loop(rest, row, col + 1, trees)
    "\n" <> rest -> parse_loop(rest, row + 1, 0, trees)
    _ -> trees
  }
}

pub fn main() {
  let assert [path, ..] = argv.load().arguments
  let assert Ok(input) = simplifile.read(path)
  let input = parse(input)
  io.println("part1: " <> string.inspect(pt_1(input)))
  io.println("part2: " <> string.inspect(pt_2(input)))
}
