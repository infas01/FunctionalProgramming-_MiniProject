-- ============================================================================
-- MEMBER 1: DATA STRUCTURES & DATABASE
-- ============================================================================
-- This module defines the custom types used throughout the application.
-- It serves as the single source of truth for data structures, ensuring
-- modularity and type safety across the project[cite: 1182].

module DataTypes where

-- ==========================================
-- 1. TYPE DEFINITIONS
-- ==========================================

-- We use 'deriving (Show, Eq, Read)' to automatically generate code for:
-- 1. Printing to screen (Show) [cite: 1132]
-- 2. Comparing for equality (Eq) [cite: 1125]
-- 3. Reading from strings (Read) [cite: 1136]

-- Category: Represents the department a product belongs to.
-- Using a custom data type prevents spelling errors (e.g., "Elecronics")
-- which improves correctness[cite: 485].
data Category = Electronics | Clothing | Books | Food | Home
    deriving (Show, Eq, Read)

-- Product: Represents an item in the store.
-- We use Record Syntax here to name the fields, making the code
-- more readable and maintainable[cite: 488].
-- Fields:
--   - productName: Text string [cite: 978]
--   - productPrice: Double precision float for currency [cite: 981]
--   - productCategory: The custom Category type defined above
data Product = Product {
    productName :: String,
    productPrice :: Double,
    productCategory :: Category
} deriving (Show, Eq, Read)

-- Sale: Represents a single transaction.
-- It links a Product to the quantity sold and the date.
data Sale = Sale {
    saleProduct :: Product, 
    saleQuantity :: Int,        -- Int for whole numbers [cite: 979]
    saleDate :: String          -- Simple date string (YYYY-MM-DD)
} deriving (Show, Eq, Read)

-- ==========================================
-- 2. DUMMY DATABASE (TEST DATA)
-- ==========================================
-- Functional programming uses immutable lists. This list represents
-- our "database" of transactions.

-- Region A Sales: Used for general reporting
testSales :: [Sale]
testSales = [
    -- Sale: (Product Name, Price, Category), Quantity, Date
    Sale (Product "Laptop" 1200.00 Electronics) 1 "2023-10-01",
    Sale (Product "T-Shirt" 25.00 Clothing) 3 "2023-10-01",
    Sale (Product "Headphones" 150.00 Electronics) 2 "2023-10-02",
    Sale (Product "Cookbook" 35.00 Books) 1 "2023-10-02",
    Sale (Product "Apple" 0.50 Food) 10 "2023-10-03",
    Sale (Product "Jeans" 50.00 Clothing) 1 "2023-10-03",
    Sale (Product "Blender" 45.00 Home) 1 "2023-10-04",
    Sale (Product "Smartphone" 800.00 Electronics) 1 "2023-10-04",
    Sale (Product "Coffee" 5.00 Food) 4 "2023-10-05"
    ]

-- Region B Sales: Used for the Parallel Processing requirement
-- Member 3 will process this list simultaneously with Region A.
testSalesRegionB :: [Sale]
testSalesRegionB = [
    Sale (Product "Monitor" 300.00 Electronics) 5 "2023-10-01",
    Sale (Product "Keyboard" 100.00 Electronics) 10 "2023-10-02",
    Sale (Product "Desk Chair" 120.00 Home) 2 "2023-10-03",
    Sale (Product "Novel" 15.00 Books) 3 "2023-10-04"
    ]