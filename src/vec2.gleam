pub type Vec2 =
  #(Int, Int)

pub fn translate(a: Vec2, delta: Vec2) {
  #(a.0 + delta.0, a.1 + delta.1)
}

pub fn in_bounds(min: Vec2, max: Vec2, pos: Vec2) {
  pos.0 >= min.0 && pos.0 <= max.0 && pos.1 >= min.1 && pos.1 <= max.1
}
