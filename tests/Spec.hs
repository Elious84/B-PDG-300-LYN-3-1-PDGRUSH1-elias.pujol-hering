module Main (main) where

import Test.Hspec
import PushwapChecker

main :: IO ()
main = hspec $ do
  describe "isSorted" $ do
    it "returns True for a sorted list and empty l_b" $
      isSorted ([1, 2, 3], []) `shouldBe` True

    it "returns False for an unsorted list in l_a" $
      isSorted ([3, 2, 1], []) `shouldBe` False

    it "returns False when l_b is not empty" $
      isSorted ([1, 2, 3], [4]) `shouldBe` False

  describe "rotate" $ do
    it "rotates a list to the left" $
      rotate [1, 2, 3] `shouldBe` [2, 3, 1]

    it "returns an empty list when given an empty list" $
      rotate [] `shouldBe` []

  describe "reverseRotate" $ do
    it "rotates a list to the right" $
      reverseRotate [1, 2, 3] `shouldBe` [3, 1, 2]

  describe "swapHelper" $ do
    it "swaps the first two elements of a list" $
      swapHelper [1, 2, 3] 0 1 `shouldBe` [2, 1, 3]

    it "returns the list unchanged when the list has less than two elements" $
      swapHelper [1] 0 1 `shouldBe` [1]
      
  describe "addToList" $ do
    it "add an element at the beginning of a list" $
      addToList [3, 4, 5] 2 `shouldBe` [2, 3, 4, 5]

  describe "findOperator" $ do
    it "applies the 'sa' operation to swap the first two elements of l_a" $
      findOperator ["sa"] ([2, 1, 3], []) `shouldBe` Just ([1, 2, 3], [])