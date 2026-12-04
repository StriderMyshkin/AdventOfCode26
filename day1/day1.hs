import Data.IntMap as I
import Data.Tuple( swap )
import Data.List( sort )

-- Good haskell question:
-- Why isn't the following signature correct:
-- solve :: [a] -> [a] -> String -> String
solve :: (forall a. [a] -> [a]) -> String -> String
solve f input = show $ product $ fmap snd $ take 3 $ f $ sort $ fmap swap $ I.toList $ I.fromListWith (+) $ fmap (\x -> (x,1)) $ fmap (read :: (String -> Int)) $ lines input

main = interact $ (\(a,b) -> "Part 1: " ++ a ++ "\n" ++ "Part 2: " ++ b) . (\a -> (solve reverse a, solve id a))
