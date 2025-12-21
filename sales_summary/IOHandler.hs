module IOHandler where

import DataTypes
import Processing
import System.IO (hFlush, stdout)

printMenu :: IO ()
printMenu = do
    putStrLn "\nSELECT AN OPTION:"
    putStrLn "1. View Database Status"
    putStrLn "2. Generate Daily Sales Report (Region A)"
    putStrLn "3. Generate Daily Sales Report (Region B)"
    putStrLn "4. Compare Regional Performance (Parallel)"
    putStrLn "5. Search Sales by Category"
    putStrLn "6. Advanced FP Features Demo"
    putStrLn "7. Sales Statistics (Fold Operations)"
    putStrLn "8. Exit"
    putStr "Enter choice > "
    hFlush stdout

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

printDatabaseStatus :: [Sale] -> [Sale] -> IO ()
printDatabaseStatus listA listB = do
    putStrLn $ "\n[STATUS] System Loaded."
    putStrLn $ "[STATUS] Region A Records: " ++ show (length listA)
    putStrLn $ "[STATUS] Region B Records: " ++ show (length listB)

-- Handle advanced features demonstration
handleAdvancedFeatures :: [Sale] -> IO ()
handleAdvancedFeatures salesData = do
    putStrLn "\n============================================"
    putStrLn "   ADVANCED FUNCTIONAL PROGRAMMING DEMO"
    putStrLn "============================================"
    
    -- 1. List Comprehension Demo
    putStrLn "\n--- LIST COMPREHENSION ---"
    putStrLn "All product names: "
    putStrLn $ show (getProductNames salesData)
    putStrLn "\nDiscounted sales (qty > 5):"
    putStrLn $ show (getDiscountedSales salesData)
    
    -- 2. Function Composition Demo
    putStrLn "\n--- FUNCTION COMPOSITION ---"
    putStrLn "Total revenue (using composition): "
    putStrLn $ "$" ++ show (totalRevenueComposed salesData)
    putStrLn "All base prices:"
    putStrLn $ show (getAllPrices salesData)
    
    -- 3. Maybe Type Demo
    putStrLn "\n--- MAYBE TYPE (Safe Operations) ---"
    putStr "Find 'Laptop': "
    case findSaleByName "Laptop" salesData of
        Just sale -> putStrLn $ "Found! Price: $" ++ show (productPrice (saleProduct sale))
        Nothing   -> putStrLn "Not found"
    
    putStr "Find 'InvalidProduct': "
    case findSaleByName "InvalidProduct" salesData of
        Just sale -> putStrLn $ "Found! Price: $" ++ show (productPrice (saleProduct sale))
        Nothing   -> putStrLn "Not found (safely handled)"
    
    putStr "Average revenue: "
    case averageRevenue salesData of
        Just avg -> putStrLn $ "$" ++ show avg
        Nothing  -> putStrLn "No sales data"
    
    -- 4. Either Type Demo
    putStrLn "\n--- EITHER TYPE (Error Messages) ---"
    putStr "Parse 'Electronics': "
    case parseCategory "Electronics" of
        Right cat -> putStrLn $ "Success: " ++ show cat
        Left err  -> putStrLn $ "Error: " ++ err
    
    putStr "Parse 'InvalidCat': "
    case parseCategory "InvalidCat" of
        Right cat -> putStrLn $ "Success: " ++ show cat
        Left err  -> putStrLn $ "Error: " ++ err
    
    -- 5. Currying & Partial Application Demo
    putStrLn "\n--- CURRYING & PARTIAL APPLICATION ---"
    putStrLn $ "VAT on $100: $" ++ show (applyVAT 100)
    putStrLn $ "Luxury Tax on $100: $" ++ show (applyLuxuryTax 100)
    putStrLn $ "Electronics sales count: " ++ show (length (electronicsSales salesData))
    
    -- 6. Lazy Evaluation Demo
    putStrLn "\n--- LAZY EVALUATION ---"
    putStrLn "5-year revenue projection (10% growth):"
    putStrLn $ show (getProjection 5 0.1)
    putStrLn "(Computed lazily - infinite list truncated)"

-- Handle statistics display using fold operations
handleStatistics :: [Sale] -> IO ()
handleStatistics salesData = do
    putStrLn "\n============================================"
    putStrLn "   SALES STATISTICS (FOLD OPERATIONS)"
    putStrLn "============================================"
    
    putStrLn $ "\nTotal Quantity Sold: " ++ show (totalQuantitySold salesData) ++ " items"
    putStrLn $ "Maximum Sale Value: $" ++ show (maxSaleValue salesData)
    putStrLn $ "Minimum Sale Value: $" ++ show (minSaleValue salesData)
    putStrLn $ "\nProduct List (foldr): " ++ buildProductList salesData
    
    putStrLn "\n--- This demonstrates FOLD operations ---"
    putStrLn "foldl: Process list left-to-right"
    putStrLn "foldr: Process list right-to-left"