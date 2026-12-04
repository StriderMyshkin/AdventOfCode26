app [main!] { pf: platform "https://github.com/roc-lang/basic-cli/releases/download/0.28.1/7brgwR8YUqfeGrkdfF1V4GPPN7DnP7ftqub9KcrTEZtr.tar.zst" }

import pf.Stdin
import pf.Stdout

fst : (k,v) -> k
fst = |t| { t.0 }

snd : (k,v) -> v
snd = |t| { t.1 }

main! = |_| {
  var $freq = Dict.empty()
  for! line in Stdin.lines() {
    k = U64.from_str(line?.to_str())?
    $freq = match $freq.get(k) {
      Ok(v) => $freq.insert(k, v + 1)
      Err(_) => $freq.insert(k, 1.U64)
    }
  }

  sorted = List.sort_by($freq.to_list(), snd)
  part1 = sorted.iter_rev().take_first(3).map(fst).product()?.to_str()
  part2 = sorted.iter().take_first(3).map(fst).product()?.to_str()

  _ = Stdout.write!("Part 1: ${part1}\n")
  _ = Stdout.write!("Part 2: ${part2}")
  Ok({})
}
