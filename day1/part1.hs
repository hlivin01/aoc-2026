import Data.ByteString (sort)
import Data.List (sortOn)
import Data.List.NonEmpty (sortWith)
import Data.Map qualified as Map
import Data.Ord

main :: IO ()
main = do
  input <- readFile "input.txt"
  let linesOfInput = lines input
  let frequencies = Map.fromListWith (+) [(x, 1) | x <- linesOfInput]
  let sortedFrequencies = sortOn (Down . snd) (Map.toList frequencies)
  let topThree = take 3 sortedFrequencies
  let topProduct = product (map (read . fst) topThree)

  print topProduct
