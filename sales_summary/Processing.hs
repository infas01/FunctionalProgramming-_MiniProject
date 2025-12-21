-- ============================================================================
-- MEMBER 2: CORE LOGIC & CALCULATIONS
-- ============================================================================
-- This module contains the "Pure Functions" that drive the application.
-- None of these functions perform Input/Output (IO). They are fully testable
-- and predictable (e.g., calculateTax will always return the same result
-- for the same input).

module Processing where

import DataTypes

-- ==========================================
-- 1. CONSTANTS (Configuration)
-- ==========================================
-- We define these here so they are easy to change later.
vatRate :: Double
vatRate = 0.15  -- 15% Tax

discountThreshold :: Int
discountThreshold = 5 -- Buy more than 5 items to get a discount

discountRate :: Double
discountRate = 0.10 -- 10% Discount

-- ==========================================
-- 2. CALCULATION FUNCTIONS
-- ==========================================

-- Calculates the raw cost of a single sale (Price * Quantity).
-- This demonstrates basic arithmetic in a pure function.
lineItemTotal :: Sale -> Double
lineItemTotal sale = 
    let price = productPrice (saleProduct sale)
        qty   = fromIntegral (saleQuantity sale) -- Convert Int to Double
    in price * qty

-- Applies a discount rule: If quantity > 5, apply 10% discount.
-- This demonstrates "Conditional Logic" without using if-statements (using Guards).
applyDiscount :: Sale -> Double
applyDiscount sale
    | saleQuantity sale > discountThreshold = rawTotal * (1 - discountRate)
    | otherwise                             = rawTotal
    where 
        rawTotal = lineItemTotal sale

-- Calculates the Tax (VAT) on a specific amount.
calculateTax :: Double -> Double
calculateTax amount = amount * vatRate

-- Calculates the Grand Total Revenue for a list of sales.
-- This demonstrates the "Map-Reduce" pattern common in Big Data:
-- 1. Map: Convert each Sale object into a Double (the final price)
-- 2. Sum: Add them all up
totalRevenue :: [Sale] -> Double
totalRevenue sales = sum (map applyDiscount sales)

-- ==========================================
-- 3. FILTERING FUNCTIONS (Data Pipeline)
-- ==========================================

-- Filters the list to show only sales from a specific category.
-- This allows Member 4 (Interface) to implement a "Search" feature.
filterByCategory :: Category -> [Sale] -> [Sale]
filterByCategory targetCategory sales = 
    filter (\s -> productCategory (saleProduct s) == targetCategory) sales

-- Finds high-value transactions (e.g., sales over $500).
-- Useful for auditing or identifying VIP sales.
filterHighValue :: Double -> [Sale] -> [Sale]
filterHighValue threshold sales = 
    filter (\s -> applyDiscount s > threshold) sales