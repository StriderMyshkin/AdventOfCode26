import qualified Data.Set as M

type Loc = (Int, Int)

treeLocs :: [String] -> M.Set Loc
treeLocs grid = go grid 0
  where
    go [] _ = M.empty
    go (y:ys) row = M.union (go2 y 0) (go ys (row+1))
      where
        go2 [] _ = M.empty
        go2 (x:xs) col =
          if x == '#'
            then M.insert (row,col) (go2 xs (col+1))
            else go2 xs (col+1)

-- Brute force. Part2 takes longer than I want it to take
-- So need to prune some branches
part1 nrows ncols r c =
  [[(r+l,c),(r,c+l),(r+l,c+l)] | l <- take (min ncols nrows) [1,2..]]

-- We pin a coord, then pick a length and rotate. The manhattan
-- distance between the adjacent coords remain the same but the
-- diagonal one varies. Hence it is kind wacky. I don't entirely
-- understand why rotation in a 2d grid behaves like that but
-- the pattern seems to hold.
-- We only rotate by 90 degrees so as to not overcount
part2 nrows ncols r c =
  [[(r+(l-rot),c-rot),(r+rot,c+(l-rot)),(r+l,c+(l-2*rot))]
    | l <- take (ncols + nrows) [1,2..]
    , rot <- take l [0,1..] ]

findSqrs :: Int -> Int -> M.Set Loc -> Loc -> Int
findSqrs nrows ncols locs (r,c) = other
  where
    other =
      foldr (+) 0
        . fmap (fromEnum
        . all (==True)
        . fmap ((flip M.member) locs) )
        $ part1 nrows ncols r c

solve :: [String] -> String
solve input = show . foldr (+) 0 . fmap (findSqrs nrows ncols locs) $ M.toList locs
  where
    nrows = length input
    ncols =
      case input of
        (x:_) -> length x
        _ -> undefined
    locs = treeLocs input

main :: IO ()
main = interact (solve . lines)

