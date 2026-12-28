module Day02.ProductRangeValidatorSpec (spec) where

import Day02.ProductRangeValidator
import qualified Day02.ProductValidatorSimple as Simple
import qualified Day02.ProductValidatorComplex as Complex
import Test.Hspec

spec :: Spec
spec = describe "ProductRangeValidator" $ do
  it "should handle a single valid product" $ do
    invalidProductIdTotal Simple.isValidProduct "23-23" `shouldBe` 0
  it "should handle a single invalid product" $ do
    invalidProductIdTotal Simple.isValidProduct "22-22" `shouldBe` 22
  it "should handle two invalid products" $ do
    invalidProductIdTotal Simple.isValidProduct "11-22" `shouldBe` 33
  it "should calculate multiple products" $ do
    invalidProductIdTotal Simple.isValidProduct "11-22,95-115" `shouldBe` 132

  describe "Acceptance Test - Part 1" $ do
    it "should match the example" $
      invalidProductIdTotal Simple.isValidProduct 
        "11-22,95-115,998-1012,1188511880-1188511890,222220-222224,1698522-1698528,446443-446449,38593856-38593862,565653-565659,824824821-824824827,2121212118-2121212124"
        `shouldBe` 1227775554

  describe "Puzzle Part 1" $ do
    it "should solve Part 1" $ do
      fileContents <- readFile "inputs/day02.txt"
      invalidProductIdTotal Simple.isValidProduct fileContents `shouldBe` 18952700150

  describe "Acceptance Test - Part 2" $ do
    it "should match the example" $ do
      invalidProductIdTotal
        Complex.isValidProduct
        "11-22,95-115,998-1012,1188511880-1188511890,222220-222224,1698522-1698528,446443-446449,38593856-38593862,565653-565659,824824821-824824827,2121212118-2121212124"
        `shouldBe` 4174379265

  describe "Puzzle Part 2" $ do
    it "should solve Part 2" $ do
      fileContents <- readFile "inputs/day02.txt"
      invalidProductIdTotal Complex.isValidProduct fileContents `shouldBe` 28858486244