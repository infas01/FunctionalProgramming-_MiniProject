module Processing where

import DataTypes

vatRate :: Double
vatRate = 0.15

discountThreshold :: Int
discountThreshold = 5

discountRate :: Double
discountRate = 0.10

lineItemTotal :: Sale -> Double
lineItemTotal sale = 
    let price = productPrice (saleProduct sale)
        qty   = fromIntegral (saleQuantity sale)
    in price * qty

applyDiscount :: Sale -> Double
applyDiscount sale
    | saleQuantity sale > discountThreshold = rawTotal * (1 - discountRate)
    | otherwise                             = rawTotal
    where rawTotal = lineItemTotal sale

calculateTax :: Double -> Double
calculateTax amount = amount * vatRate

totalRevenue :: [Sale] -> Double
totalRevenue sales = sum (map applyDiscount sales)

filterByCategory :: Category -> [Sale] -> [Sale]
filterByCategory targetCategory sales = 
    filter (\s -> productCategory (saleProduct s) == targetCategory) sales

filterHighValue :: Double -> [Sale] -> [Sale]
filterHighValue threshold sales = 
    filter (\s -> applyDiscount s > threshold) sales

getProductNames :: [Sale] -> [String]
getProductNames sales = [productName (saleProduct s) | s <- sales]

getDiscountedSales :: [Sale] -> [(String, Double)]
getDiscountedSales sales = 
    [(productName (saleProduct s), applyDiscount s) | s <- sales, saleQuantity s > discountThreshold]

totalRevenueComposed :: [Sale] -> Double
totalRevenueComposed = sum . map applyDiscount

getSaleCategory :: Sale -> Category
getSaleCategory = productCategory . saleProduct

getAllPrices :: [Sale] -> [Double]
getAllPrices = map (productPrice . saleProduct)

findSaleByName :: String -> [Sale] -> Maybe Sale
findSaleByName name [] = Nothing
findSaleByName name (s:ss)
    | productName (saleProduct s) == name = Just s
    | otherwise = findSaleByName name ss

findFirstHighValue :: Double -> [Sale] -> Maybe Sale
findFirstHighValue threshold sales = 
    case filterHighValue threshold sales of
        []    -> Nothing
        (x:_) -> Just x

safeDivide :: Double -> Double -> Maybe Double
safeDivide _ 0 = Nothing
safeDivide x y = Just (x / y)

averageRevenue :: [Sale] -> Maybe Double
averageRevenue [] = Nothing
averageRevenue sales = safeDivide (totalRevenue sales) (fromIntegral (length sales))

applyTaxRate :: Double -> Double -> Double
applyTaxRate rate amount = amount * rate

applyVAT :: Double -> Double
applyVAT = applyTaxRate vatRate

applyLuxuryTax :: Double -> Double
applyLuxuryTax = applyTaxRate 0.25

electronicsSales :: [Sale] -> [Sale]
electronicsSales = filterByCategory Electronics

projectedRevenues :: Double -> [Double]
projectedRevenues growthRate = iterate (* (1 + growthRate)) 1000

monthNumbers :: [Int]
monthNumbers = [1..]

getProjection :: Int -> Double -> [Double]
getProjection n rate = take n (projectedRevenues rate)

firstNHighValue :: Int -> Double -> [Sale] -> [Sale]
firstNHighValue n threshold = take n . filterHighValue threshold

parseCategory :: String -> Either String Category
parseCategory "Electronics" = Right Electronics
parseCategory "Clothing"    = Right Clothing
parseCategory "Books"       = Right Books
parseCategory "Food"        = Right Food
parseCategory "Home"        = Right Home
parseCategory invalid       = Left ("Unknown category: " ++ invalid)

validateAmount :: Double -> Either String Double
validateAmount amount
    | amount < 0    = Left "Amount cannot be negative"
    | amount > 100000 = Left "Amount exceeds maximum limit"
    | otherwise     = Right amount

totalQuantitySold :: [Sale] -> Int
totalQuantitySold = foldl (\acc sale -> acc + saleQuantity sale) 0

maxSaleValue :: [Sale] -> Double
maxSaleValue [] = 0
maxSaleValue sales = foldl (\acc sale -> max acc (applyDiscount sale)) 0 sales

minSaleValue :: [Sale] -> Double
minSaleValue [] = 0
minSaleValue (s:ss) = foldl (\acc sale -> min acc (applyDiscount sale)) (applyDiscount s) ss

buildProductList :: [Sale] -> String
buildProductList = foldr (\sale acc -> productName (saleProduct sale) ++ ", " ++ acc) ""