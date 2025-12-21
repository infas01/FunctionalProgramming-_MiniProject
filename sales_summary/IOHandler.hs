module IOHandler where

import DataTypes
import Processing
import System.IO (hFlush, stdout)

-- Print a menu option
printMenu :: IO ()
printMenu = do
    putStrLn "\nSELECT AN OPTION:"
    putStrLn "1. View Database Status"
    putStrLn "2. Generate Daily Sales Report"
    putStrLn "3. Compare Regional Performance (Parallel)"
    putStrLn "4. Search Sales by Category"
    putStrLn "5. Exit"
    putStr "Enter choice > "
    hFlush stdout -- Ensures the prompt prints immediately

-- Handle the search interaction
handleSearch :: [Sale] -> IO ()
handleSearch salesData = do
    putStrLn "\nAvailable Categories: Electronics, Clothing, Books, Food, Home"
    putStr "Type category name: "
    hFlush stdout
    input <- getLine
    
    let category = case input of
            "Electronics" -> Just Electronics
            "Clothing"    -> Just Clothing
            "Books"       -> Just Books
            "Food"        -> Just Food
            "Home"        -> Just Home
            _             -> Nothing
            
    case category of
        Just cat -> do
            let results = filterByCategory cat salesData
            let total = totalRevenue results
            putStrLn $ "\nFound " ++ show (length results) ++ " sales for " ++ show cat
            putStrLn $ "Total Revenue for Category: $" ++ show total
        Nothing -> putStrLn "Error: Unknown category."

-- Print database stats
printDatabaseStatus :: [Sale] -> [Sale] -> IO ()
printDatabaseStatus listA listB = do
    putStrLn $ "\n[STATUS] System Loaded."
    putStrLn $ "[STATUS] Region A Records: " ++ show (length listA)
    putStrLn $ "[STATUS] Region B Records: " ++ show (length listB)