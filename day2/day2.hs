import Data.Maybe (fromJust)
import qualified Data.IntMap as M

-- roygbv roygbv
-- 012345

waypoints = "roygbv"

pos :: Integral a => Char -> a
pos c = fromJust $ lookup c $ zip waypoints [0,1..]

dist :: Integral a => Char -> Char -> a
dist a b = if d1 < d2 then d2 - d1 else d2 - d1 + 6
  where d1 = pos a; d2 = pos b

part1 :: Integral a => String -> Char -> a
part1 [] _ = 0
part1 (x:xs) curr = dist curr x + (part1 xs x)

-- r: rvbgyo (012345)
-- o: orvbgy (501234)
-- y: yorvbg (450123)
-- ...
pick :: M.IntMap Int -> Int -> Int
pick count k = fst . (\(x:_) -> x) . dropWhile ((== False) . snd) $ zip s [M.member x count | x <- s]
  where
    s = [((pos x) + k) `mod` 6 | x <- "rvbgyo"]

counts :: String -> M.IntMap Int
counts [] = M.empty
counts (x:xs) = M.insertWith (+) (pos x) 1 $ counts xs

-- Exhaust r first, then pick next best and exhaust that, and repeat
part2 :: Integral a => String -> a
part2 xs = (flip part1) 'r' $ go (counts xs) 0
  where
    go freq curr =
      let p = pick freq curr; v = fromJust $ M.lookup p freq; in
        if M.null freq
          then []
          else (take v . repeat $ (waypoints !! p) ) ++ (go (M.delete p freq) p)


main :: IO ()
main = do
  prog <- getLine
  putStr "Part 1: "
  putStrLn . show $ part1 prog 'r'
  putStr "Part 2: "
  putStrLn . show $ part2 prog
  return ()
