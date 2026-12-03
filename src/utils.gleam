import gleam/dict.{type Dict}
import gleam/list
import gleam/option

pub fn frequencies_by(entries: List(a), mapper: fn(a) -> b) -> Dict(b, Int) {
  entries
  |> list.fold(dict.new(), fn(counts, entry) {
    dict.upsert(counts, mapper(entry), fn(value) { option.unwrap(value, 0) + 1 })
  })
}

pub fn list_of_ints(input: String) {
  list_of_ints_loop(input, 0, [])
}

fn list_of_ints_loop(input: String, acc_value: Int, acc: List(Int)) {
  case input {
    "0" <> rest -> list_of_ints_loop(rest, acc_value * 10 + 0, acc)
    "1" <> rest -> list_of_ints_loop(rest, acc_value * 10 + 1, acc)
    "2" <> rest -> list_of_ints_loop(rest, acc_value * 10 + 2, acc)
    "3" <> rest -> list_of_ints_loop(rest, acc_value * 10 + 3, acc)
    "4" <> rest -> list_of_ints_loop(rest, acc_value * 10 + 4, acc)
    "5" <> rest -> list_of_ints_loop(rest, acc_value * 10 + 5, acc)
    "6" <> rest -> list_of_ints_loop(rest, acc_value * 10 + 6, acc)
    "7" <> rest -> list_of_ints_loop(rest, acc_value * 10 + 7, acc)
    "8" <> rest -> list_of_ints_loop(rest, acc_value * 10 + 8, acc)
    "9" <> rest -> list_of_ints_loop(rest, acc_value * 10 + 9, acc)
    "\n" <> rest -> list_of_ints_loop(rest, 0, [acc_value, ..acc])
    _ -> acc
  }
}
