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
swapHelper xs a b = sa xs a b (myNth xs a) (myNth xs b) --Remarque : on peut aussi utiliser (xs !! a) et (xs !! b)

sa :: [Int] -> Int -> Int -> Int -> Int -> [Int]
sa [] _ _ _ _ = []
sa (x:xs) 0 b e1 e2 = [e2] ++ (sa xs (0-1) (b-1) e1 e2)
sa (x:xs) a 0 e1 e2 = [e1] ++ (sa xs (a-1) (0-1) e1 e2)
sa (x:xs) a b e1 e2 = [x] ++ (sa xs (a-1) (b-1) e1 e2)

findOperator :: [String] -> [Int] -> Maybe [Int]
findOperator [] l = Just l
findOperator (x:xs) l = case x of
    "sa" -> if length l < 2
        then Nothing
        else findOperator xs (swapHelper l 0 1)
    _ -> findOperator xs l --A remplacer par Nothing

main :: IO ()
main = do
    args <- getArgs
    contents <- getContents
    let l_a = map read args
    let op = words contents
    if all readInt args then print "True"
        else exitWith (ExitFailure 84)
    case findOperator op l_a of
        Just result -> print result
        Nothing -> exitWith (ExitFailure 84)