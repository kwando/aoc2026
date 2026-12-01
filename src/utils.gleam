import gleam/dict.{type Dict}
import gleam/int
import gleam/list
import gleam/option
import gleam/string

pub fn frequencies_by(entries: List(a), mapper: fn(a) -> b) -> Dict(b, Int) {
  entries
  |> list.fold(dict.new(), fn(counts, entry) {
    dict.upsert(counts, mapper(entry), fn(value) { option.unwrap(value, 0) + 1 })
  })
}

pub fn list_of_ints(input: String, delimiter: String) {
  let assert Ok(integers) =
    input
    |> string.trim_end
    |> string.split(delimiter)
    |> list.try_map(fn(value) { value |> string.trim |> int.parse })

  integers
}
