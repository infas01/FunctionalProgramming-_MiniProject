module Utils where

import DataTypes
import Processing
import Control.Parallel (par, pseq)
import Text.Printf (printf)

-- ==========================================
-- 1. FORMATTING UTILITIES (Pure)
-- ==========================================

-- Formats the daily report into a string
generateDailyReport :: [Sale] -> String
generateDailyReport sales = 
    let 
        total = totalRevenue sales
        tax   = calculateTax total
        grandTotal = total + tax
        lineItems = map formatSale sales
    in 
        unlines [
            "------------------------------------------------",
            "              DAILY SALES REPORT                ",
            "------------------------------------------------"
        ] ++ unlines lineItems ++ unlines [
            "------------------------------------------------",
            printf "Subtotal:      $%.2f" total,
            printf "VAT (15%%):     $%.2f" tax,
            printf "GRAND TOTAL:   $%.2f" grandTotal,
            "------------------------------------------------"
        ]

formatSale :: Sale -> String
formatSale sale = 
    let product = saleProduct sale
        name = productName product
        qty  = saleQuantity sale
        cost = lineItemTotal sale
    in printf "%-20s x%2d   $%.2f" name qty cost

-- ==========================================
-- 2. PARALLEL PROCESSING UTILITY
-- ==========================================

compareRegions :: [Sale] -> [Sale] -> String
compareRegions regionASales regionBSales =
    let 
        totalA = totalRevenue regionASales
        totalB = totalRevenue regionBSales
    in 
        -- Parallelism: Calculate totalB on a spark while totalA runs
        totalB `par` (totalA `pseq` formatComparison totalA totalB)

formatComparison :: Double -> Double -> String
formatComparison a b = 
    unlines [
        "========================================",
        "       REGIONAL PERFORMANCE COMPARE     ",
        "========================================",
        printf "Region A Revenue:   $%.2f" a,
        printf "Region B Revenue:   $%.2f" b,
        "----------------------------------------",
        printf "Combined Total:     $%.2f" (a + b),
        "========================================"
    ]