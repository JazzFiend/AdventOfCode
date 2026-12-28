module Day02.ProductValidatorSimpleSpec (spec) where

import Day02.ProductValidatorSimple
import Test.Hspec

spec :: Spec
spec = describe "Product Validator Simple" $ do
  it "should return false for an empty ID" $
    isValidProduct "" `shouldBe` False
  it "should return true for a single digit product id" $
    isValidProduct "5" `shouldBe` True
  it "should return true for two different digits" $
    isValidProduct "46" `shouldBe` True
  it "should return false for two duplicated digits" $
    isValidProduct "88" `shouldBe` False
  it "should return true for duplicated digits later in the number" $
    isValidProduct "3599" `shouldBe` True
  it "should return false when duplicating multiple numbers twice" $
    isValidProduct "678678" `shouldBe` False
  it "should return true when duplicating a sequence three times" $
    isValidProduct "121212" `shouldBe` True
  it "should return true when a sequence is duplicated with other digits" $
    isValidProduct "123123124" `shouldBe` True
