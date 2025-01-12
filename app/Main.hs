{-
-- EPITECH PROJECT, 2022
-- $PROJECT_NAME
-- File description:
-- $DESCRIPTION
-}

module Main where

import System.Environment (getArgs)
import System.Exit (exitWith, ExitCode(ExitFailure))
import PushwapChecker (isSorted, findOperator, display_ko, readInt)

main :: IO ()
main = do
    args <- getArgs
    contents <- getContents
    let l_a = map read args
    let op = words contents
    if all readInt args then return ()
        else exitWith (ExitFailure 84)
    case findOperator op (l_a, []) of
        Just r -> if isSorted r then putStrLn "OK" else display_ko r
        Nothing -> exitWith (ExitFailure 84)