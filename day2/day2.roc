app [main!] { pf: platform "https://github.com/roc-lang/basic-cli/releases/download/0.28.1/7brgwR8YUqfeGrkdfF1V4GPPN7DnP7ftqub9KcrTEZtr.tar.zst" }

import pf.Stdin
import pf.Stdout

pattern : Str
pattern = "roygbv"

pos : U8 -> U64
pos = |w| {
  var $i = 0
  for v in pattern.to_utf8() {
    if v == w {
      return $i
    }
    $i = $i + 1
  }
  0 # TODO: die
}

dist : U8, U8 -> U64
dist = |a,b| {
  d1 = pos(a)
  d2 = pos(b)
  if d1 < d2 {
    d2 - d1
  } else {
    6 - (d1 - d2)
  }
}

counts : Str -> Dict( U8, U64 )
counts = |s| {
  var $freq = Dict.empty()
  for c in s.to_utf8() {
    $freq = match $freq.get(c) {
      Ok(v) => $freq.insert(c, v + 1)
      Err(_) => $freq.insert(c, 1)
    }
  }
  $freq
}

main! = |_| {
  # Starts at a red waypoint
  # The program says which is the next waypoint
  # Return the distance that you travelled

  program = Stdin.line!()?
  var $curr = 'r'
  var $part1 = 0
  for! w in program.iter_utf8() {
    $part1 = $part1 + dist($curr,w)
    $curr = w
  }

  _ = Stdout.write!("Part 1: ${$part1.to_str()}\n")
  # _ = Stdout.write!("Part 2: ${part2}")
  Ok({})
}
