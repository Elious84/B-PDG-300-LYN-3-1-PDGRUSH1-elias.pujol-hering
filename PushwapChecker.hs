{-
-- EPITECH PROJECT, 2022
-- $PROJECT_NAME
-- File description:
-- $DESCRIPTION
-}

import Data.Char
import Control.Monad.State
import System.Environment
import System.Exit
import Data.List (sort)

isSorted :: ([Int], [Int]) -> Bool
isSorted (l_a, l_b) = if l_a == sort l_a && l_b == [] then True else False

myAppend :: [ a ] -> [ a ] -> [ a ]
myAppend [] a = a
myAppend (a:as) y = a : myAppend as y

myReverse :: [a] -> [a]
myReverse [] = []
myReverse (a : as) = myAppend (myReverse as) [a]

reverseRotate :: [Int] -> [Int]
reverseRotate l = myReverse (rotate (myReverse l))

rotate :: [Int] -> [Int]
rotate (x:xs) = xs ++ [x]
rotate [] = []

myReadInt :: [Char] -> Bool
myReadInt [] = True
myReadInt (c:cs) = if isDigit c == True then myReadInt cs else False

readInt :: [Char] -> Bool
readInt [] = True
readInt str = if myReadInt str == True then True else False

myNth :: [a] -> Int -> a
myNth _ b | b < 0 = error "negative list"
myNth [] _ = error "too large"
myNth (x:xs) y = if y == 0 then x else myNth xs (y - 1)

swapHelper :: [Int] -> Int -> Int -> [Int]
swapHelper xs a b = if length xs < 2
    then xs
    else sa xs a b (myNth xs a) (myNth xs b)
--swapHelper xs a b = sa xs a b (myNth xs a) (myNth xs b) Remarque : on peut aussi utiliser (xs !! a) et (xs !! b)

sa :: [Int] -> Int -> Int -> Int -> Int -> [Int]
sa [] _ _ _ _ = []
sa (x:xs) 0 b e1 e2 = [e2] ++ (sa xs (0-1) (b-1) e1 e2)
sa (x:xs) a 0 e1 e2 = [e1] ++ (sa xs (a-1) (0-1) e1 e2)
sa (x:xs) a b e1 e2 = [x] ++ (sa xs (a-1) (b-1) e1 e2)

addToList :: [Int] -> Int -> [Int]
addToList xs nb = [nb] ++ xs

findOperator5 :: [String] -> ([Int], [Int]) -> Maybe ([Int], [Int])
findOperator5 [] (l_a, l_b) = Just (l_a, l_b)
findOperator5 (x:xs) (l_a, l_b) = case x of
    "rrb" -> if length l_a < 2
        then findOperator xs (l_a, l_b)
        else findOperator xs (l_a, (reverseRotate l_b))
    "rrr" -> if length l_a < 2
        then findOperator xs (l_a, l_b)
        else findOperator xs (reverseRotate l_a, reverseRotate l_b)
    _ -> Nothing

findOperator4 :: [String] -> ([Int], [Int]) -> Maybe ([Int], [Int])
findOperator4 [] (l_a, l_b) = Just (l_a, l_b)
findOperator4 (x:xs) (l_a, l_b) = case x of
    "sb" -> findOperator xs (l_a, (swapHelper l_b 0 1))
    "sc" -> findOperator xs ((swapHelper l_a 0 1), (swapHelper l_b 0 1))
    "rra" -> if length l_a < 2
        then findOperator xs (l_a, l_b)
        else findOperator xs ((reverseRotate l_a), l_b)
    _ -> findOperator5 ([x] ++ xs) (l_a, l_b)

findOperator3 :: [String] -> ([Int], [Int]) ->  Maybe ([Int], [Int])
findOperator3 [] (l_a, l_b) = Just (l_a, l_b)
findOperator3 (x:xs) (l_a, l_b) = case x of
    "rb" -> if length l_a < 2
        then findOperator xs (l_a, l_b)
        else findOperator xs (l_a, (rotate l_b))
    "rr" -> if length l_a < 2
        then findOperator xs (l_a, l_b)
        else findOperator xs ((rotate l_a), (rotate l_b))
    _ -> findOperator4 ([x] ++ xs) (l_a, l_b)

findOperator2 :: [String] -> ([Int], [Int]) ->  Maybe ([Int], [Int])
findOperator2 [] (l_a, l_b) = Just (l_a, l_b)
findOperator2 (x:xs) (l_a, l_b) = case x of
    "pa" -> if length l_b <= 0
        then findOperator xs (l_a, l_b)
        else findOperator xs ((addToList l_a (head l_b)), (tail l_b))
    "ra" -> if length l_a < 2
        then findOperator xs (l_a, l_b)
        else findOperator xs ((rotate l_a), l_b)
    _ -> findOperator3 ([x] ++ xs) (l_a, l_b)

findOperator :: [String] -> ([Int], [Int]) ->  Maybe ([Int], [Int])
findOperator [] (l_a, l_b) = Just (l_a, l_b)
findOperator (x:xs) (l_a, l_b) = case x of
    "sa" -> findOperator xs ((swapHelper l_a 0 1), l_b)
    "pb" -> if length l_a <= 0
        then findOperator xs (l_a, l_b)
        else findOperator xs ((tail l_a), (addToList l_b (head l_a)))
    _ -> findOperator2 ([x] ++ xs) (l_a, l_b) --A remplacer par Nothing

--Faire une condition pour dire que si la liste 'contents' est inférieur ou égal a 0, alors on exit 84
main :: IO ()
main = do
    args <- getArgs
    contents <- getContents
    let l_a = map read args
    let op = words contents
    if all readInt args then return ()
        else exitWith (ExitFailure 84)
    case findOperator op (l_a, []) of
        Just result -> if isSorted result then putStrLn "OK" else putStrLn "KO"
        Nothing -> exitWith (ExitFailure 84)