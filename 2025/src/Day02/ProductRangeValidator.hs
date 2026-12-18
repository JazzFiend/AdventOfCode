module Day02.ProductRangeValidator where

import Data.List (foldl')
import Day02.ProductCollector (parseProducts)
import Day02.ProductValidator (isValidProduct)
import Data.List.Split (splitOn)

invalidProductIdSum :: String -> Int
invalidProductIdSum productRanges = sum
  where
    productRangesParsed = splitOn "," productRanges
    allProductIds = concatMap parseProducts productRangesParsed
    invalidProductIds = filter (not . isValidProduct) allProductIds
    sum = foldl' (+) 0 (map read invalidProductIds)
