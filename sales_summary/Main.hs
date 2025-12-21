module Main where

import System.IO (hSetBuffering, stdout, BufferMode(NoBuffering))
import DataTypes
import Utils
import IOHandler

main :: IO ()
main = do
    hSetBuffering stdout NoBuffering
    putStrLn "\n============================================"
    putStrLn "   HASKELL SALES SUMMARY SYSTEM"
    putStrLn "============================================"
    mainLoop

mainLoop :: IO ()
mainLoop = do
    printMenu
    choice <- getLine
    
    case choice of
        "1" -> do
            printDatabaseStatus testSales testSalesRegionB
            mainLoop
        "2" -> do
            putStrLn "\n--- GENERATING REPORT (REGION A) ---"
            putStrLn (generateDailyReport testSales)
            mainLoop
        "3" -> do
            putStrLn "\n--- GENERATING REPORT (REGION B) ---"
            putStrLn (generateDailyReport testSalesRegionB)
            mainLoop
        "4" -> do
            putStrLn "\n--- PROCESSING PARALLEL DATA ---"
            putStrLn (compareRegions testSales testSalesRegionB)
            mainLoop
        "5" -> do
            handleSearch testSales
            mainLoop
        "6" -> do
            handleAdvancedFeatures testSales
            mainLoop
        "7" -> do
            handleStatistics testSales
            mainLoop
        "8" -> do
            putStrLn "Exiting system. Have a nice day!"
            return ()
        _   -> do
            putStrLn "Invalid selection. Please try again."
            mainLoop