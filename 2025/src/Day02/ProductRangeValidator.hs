module Day02.ProductRangeValidator where

import Data.List (foldl')
import Day02.ProductCollector (parseProducts)
import Data.List.Split (splitOn)
import qualified Day02.ProductValidatorSimple as Simple
import qualified Day02.ProductValidatorComplex as Complex

invalidProductIdSum :: (String -> Bool) -> String -> Int
invalidProductIdSum isValidProduct productRanges = sum
  where
    productRangesParsed = splitOn "," productRanges
    allProductIds = concatMap parseProducts productRangesParsed
    invalidProductIds = filter (not . isValidProduct) allProductIds
    sum = foldl' (+) 0 (map read invalidProductIds)

invalidProductIdSumSimple :: String -> Int
invalidProductIdSumSimple = invalidProductIdSum Simple.isValidProduct

invalidProductIdSumComplex :: String -> Int
invalidProductIdSumComplex = invalidProductIdSum Complex.isValidProduct