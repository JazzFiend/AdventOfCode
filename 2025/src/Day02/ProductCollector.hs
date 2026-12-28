module Day02.ProductCollector
  ( parseProducts,
  )
where

import Data.List.Split (splitOn)

parseProducts :: String -> [String]
parseProducts productRange =
  case splitOn "-" productRange of
    [start, end] -> map show [read start .. read end :: Int]
    _ -> error $ "Invalid product range: " ++ productRange
