module Day01.CombinationLockWithTrackerSpec (spec) where

import Day01.CombinationLockWithTracker
import Test.Hspec

spec :: Spec
spec = describe "CombinationLockWithTracker" $ do
  it "Default Value should be set to 50 by default" $
    runCombination [] `shouldBe` LockState {position = 50, zeroCount = 0, zeroPassCount = 0}

  describe "Never hit zero" $ do
    it "One Left move should decrement the counter" $
      runCombination ["L1"] `shouldBe` LockState {position = 49, zeroCount = 0, zeroPassCount = 0}
    it "One Right move should increment the counter" $
      runCombination ["R10"] `shouldBe` LockState {position = 60, zeroCount = 0, zeroPassCount = 0}
    it "Multiple moves should land at the appropriate number" $
      runCombination ["L10", "R20", "L30"] `shouldBe` LockState {position = 30, zeroCount = 0, zeroPassCount = 0}
    it "Right Overflow should wrap around successfully" $
      runCombination ["R60"] `shouldBe` LockState {position = 10, zeroCount = 0, zeroPassCount = 1}
    it "Left Overflow should wrap around successfully" $
      runCombination ["L70"] `shouldBe` LockState {position = 80, zeroCount = 0, zeroPassCount = 1}
    it "Left turn over 100 should wrap around successfully" $
      runCombination ["L700"] `shouldBe` LockState {position = 50, zeroCount = 0, zeroPassCount = 7}
    it "Right turn over 100 should wrap around successfully" $
      runCombination ["R201"] `shouldBe` LockState {position = 51, zeroCount = 0, zeroPassCount = 2}
    it "Really Big Right Turn should wrap around successfully" $
      runCombination ["R1000"] `shouldBe` LockState {position = 50, zeroCount = 0, zeroPassCount = 10}
    it "should count zeroes correctly" $
      runCombination ["L50", "R50", "R50"] `shouldBe` LockState {position = 0, zeroCount = 2, zeroPassCount = 2}
    it "Only count landing on a zero as one passed zero" $
      runCombination ["L50", "L50"] `shouldBe` LockState {position = 50, zeroCount = 1, zeroPassCount = 1}

  describe "Acceptance Test" $ do
    it "should match the example" $
      runCombination
        ["L68", "L30", "R48", "L5", "R60", "L55", "L1", "L99", "R14", "L82"]
        `shouldBe` LockState {position = 32, zeroCount = 3, zeroPassCount = 6}

  describe "Puzzle Parts 1 and 2" $ do
    it "should solve entire puzzle" $ do
      fileContents <- readFile "inputs/day01.txt"
      let puzzleInput = lines fileContents
      runCombination puzzleInput `shouldBe` LockState {position = 23, zeroCount = 1152, zeroPassCount = 6671}
