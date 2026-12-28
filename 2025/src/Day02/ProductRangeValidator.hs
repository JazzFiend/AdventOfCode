module Day02.ProductRangeValidator where

import Data.List (foldl')
import Day02.ProductCollector (parseProducts)
import Data.List.Split (splitOn)
import qualified Day02.ProductValidatorSimple as Simple
import qualified Day02.ProductValidatorComplex as Complex

invalidProductIdTotal :: (String -> Bool) -> String -> Int
invalidProductIdTotal isValidProduct productRanges = total
  where
    productRangesParsed = splitOn "," productRanges
    allProductIds = concatMap parseProducts productRangesParsed
    invalidProductIds = filter (not . isValidProduct) allProductIds
    total = foldl' (+) 0 (map read invalidProductIds)

invalidProductIdSumSimple :: String -> Int
invalidProductIdSumSimple = invalidProductIdTotal Simple.isValidProduct

invalidProductIdSumComplex :: String -> Int
invalidProductIdSumComplex = invalidProductIdTotal Complex.isValidProduct