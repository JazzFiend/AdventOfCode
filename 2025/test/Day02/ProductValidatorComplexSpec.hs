module Day02.ProductValidatorComplexSpec (spec) where

import Day02.ProductValidatorComplex
import Test.Hspec

spec :: Spec
spec = describe "Product Validator Complex" $ do
  it "should return false for an empty ID" $ 
    isValidProduct "" `shouldBe` False
  it "should return true for an ID with no repetition" $ 
    isValidProduct "123" `shouldBe` True
  it "should return false for a duplicated number" $ 
    isValidProduct "88" `shouldBe` False
  it "should return false for a number duplicated multiple times" $
    isValidProduct "77777" `shouldBe` False
  it "should return true for a number that is not always duplicated" $
    isValidProduct "444444444448" `shouldBe` True
  it "should return false for a multi-number duplication" $
    isValidProduct "9090" `shouldBe` False
  it "should return false for a sequence duplicated multiple times" $
    isValidProduct "516516516516" `shouldBe` False
  it "should return true for a sequence that is not always duplicated" $
    isValidProduct "2468246824692468" `shouldBe` True