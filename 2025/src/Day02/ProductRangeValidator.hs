module Day02.ProductRangeValidator
  ( invalidProductIdTotal,
  )
where

import Data.List.Split (splitOn)
import Day02.ProductCollector (parseProducts)

invalidProductIdTotal :: (String -> Bool) -> String -> Int
invalidProductIdTotal isValidProduct productRanges = total
  where
    productRangesParsed = splitOn "," productRanges
    allProductIds = concatMap parseProducts productRangesParsed
    invalidProductIds = filter (not . isValidProduct) allProductIds
    total = foldl' (+) 0 (map read invalidProductIds)

