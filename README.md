# Haskell Sales Summary System

**Project:** Sales Summary

## Group Members

1. **Asam S.M.** - EG/2020/3833
2. **Hanan Ahamed M.R.** - EG/2020/3949
3. **Infas N.M.** - EG/2020/4327
4. **Arshad A.H.M.** - EG/2020/4331

---

## Problem Description & Scenario

In the retail industry, managers need quick, reliable insights into daily transaction data. This project implements a **Functional Data Processing Pipeline** that ingests raw sales data, performs financial calculations (Tax, Discounts, Totals), and generates formatted reports.

Unlike traditional imperative systems, this application uses **Pure Functions** to ensure that financial calculations are predictable and testable. It also simulates a Big Data scenario by processing sales records from two different regions **in parallel** to demonstrate concurrent performance gains.

---

## How to Run the Program

### Prerequisites

- GHC (Glasgow Haskell Compiler) - version 9.6.7 or higher
- `parallel` package (will be installed automatically if using cabal)

### Installation Steps

1. **Install dependencies:**

   ```bash
   cabal update
   cabal install --lib parallel
   ```

2. **Navigate to the project folder:**

   ```bash
   cd sales_summary
   ```

3. **Compile the code:**

   ```bash
   ghc --make Main.hs -o SalesSystem -threaded
   ```

   _(The `-threaded` flag is required for the parallel processing feature to work)_

4. **Run the application:**
   - **Windows:** `SalesSystem.exe`
   - **Mac/Linux:** `./SalesSystem`


## Functional Programming Concepts Used

This project demonstrates how FP ensures correctness and reliability.

### 1. Pure Functions & Immutability

All financial logic is separated from IO. For example, `calculateTax` in `Processing.hs` always returns the same result for the same input, making it impossible to have "state" bugs.

**Code Example:**

```haskell
calculateTax :: Double -> Double
calculateTax amount = amount * vatRate
```

### 2. Higher-Order Functions (Data Pipelines)

We use `map`, `filter`, and `sum` to build efficient data pipelines. Instead of loops, we transform lists of data functionally.

**Code Example:**

```haskell
totalRevenue :: [Sale] -> Double
totalRevenue sales = sum (map applyDiscount sales)
```

### 3. Algebraic Data Types (ADTs)

Custom types ensure type safety and prevent invalid states at compile time.

**Code Example:**

```haskell
data Category = Electronics | Clothing | Books | Food | Home
    deriving (Show, Eq, Read)
```

### 4. Parallel Processing

To demonstrate concurrency, we calculate totals for "Region A" and "Region B" simultaneously on different threads using `Control.Parallel`.

**Code Example:**

```haskell
compareRegions :: [Sale] -> [Sale] -> String
compareRegions regionASales regionBSales =
    let totalA = totalRevenue regionASales
        totalB = totalRevenue regionBSales
    in totalB `par` (totalA `pseq` formatComparison totalA totalB)
```

### 5. Recursion

We use recursion to manage the main application loop in `Main.hs` instead of `while` loops, ensuring the program state is passed explicitly.

**Code Example:**

```haskell
mainLoop :: IO ()
mainLoop = do
    printMenu
    choice <- getLine
    case choice of
        "5" -> putStrLn "Exiting..."
        _   -> processChoice choice >> mainLoop  -- Recursive call
```

### 6. Pattern Matching

Used extensively for safe data extraction and control flow.

**Code Example:**

```haskell
applyDiscount :: Sale -> Double
applyDiscount sale
    | saleQuantity sale > discountThreshold = rawTotal * (1 - discountRate)
    | otherwise                             = rawTotal
    where rawTotal = lineItemTotal sale
```

## 🖥️ Sample Input/Output

### Menu Interface:

```text
============================================
   HASKELL SALES SUMMARY SYSTEM
============================================

SELECT AN OPTION:
1. View Database Status
2. Generate Daily Sales Report
3. Compare Regional Performance (Parallel)
4. Search Sales by Category
5. Exit
Enter choice >
```

### Output (Option 1 - Database Status):

```text
[STATUS] System Loaded.
[STATUS] Region A Records: 9
[STATUS] Region B Records: 4
```

### Output (Option 2 - Daily Sales Report):

```text
--- GENERATING REPORT ---
------------------------------------------------
              DAILY SALES REPORT
------------------------------------------------
Laptop               x 1   $1200.00
T-Shirt              x 3   $75.00
Headphones           x 2   $300.00
Cookbook             x 1   $35.00
Apple                x10   $5.00
Jeans                x 1   $50.00
Blender              x 1   $45.00
Smartphone           x 1   $800.00
Coffee               x 4   $20.00
------------------------------------------------
Subtotal:      $2529.50
VAT (15%):     $379.42
GRAND TOTAL:   $2908.92
------------------------------------------------
```

### Output (Option 3 - Parallel Regional Comparison):

```text
--- PROCESSING PARALLEL DATA ---
========================================
       REGIONAL PERFORMANCE COMPARE
========================================
Region A Revenue:   $2529.50
Region B Revenue:   $2685.00
----------------------------------------
Combined Total:     $5214.50
========================================
```

### Output (Option 4 - Category Search):

```text
Available Categories: Electronics, Clothing, Books, Food, Home
Type category name: Electronics

Found 3 sales for Electronics
Total Revenue for Category: $2295.0
```

## Key Features

### Data Transformation Pipeline

```
Raw Data → Filter → Map → Aggregate → Format → Output
[Sale]   → [Sale] → [Double] → Double → String → IO ()
```

### Functional Composition

Functions are built from smaller, reusable components:

```haskell
totalRevenue = sum . map applyDiscount
```

### Separation of Concerns

- **Pure Logic**: `Processing.hs`, `Utils.hs` (100% testable)
- **IO Operations**: `IOHandler.hs`, `Main.hs` (minimal, isolated)
- **Data Definitions**: `DataTypes.hs` (type-safe schema)

---
