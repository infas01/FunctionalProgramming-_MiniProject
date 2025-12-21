module DataTypes where

data Category = Electronics | Clothing | Books | Food | Home
    deriving (Show, Eq, Read)

data Product = Product {
    productName :: String,
    productPrice :: Double,
    productCategory :: Category
} deriving (Show, Eq, Read)

data Sale = Sale {
    saleProduct :: Product, 
    saleQuantity :: Int,
    saleDate :: String
} deriving (Show, Eq, Read)

testSales :: [Sale]
testSales = [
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

testSalesRegionB :: [Sale]
testSalesRegionB = [
    Sale (Product "Monitor" 300.00 Electronics) 5 "2023-10-01",
    Sale (Product "Keyboard" 100.00 Electronics) 10 "2023-10-02",
    Sale (Product "Desk Chair" 120.00 Home) 2 "2023-10-03",
    Sale (Product "Novel" 15.00 Books) 3 "2023-10-04"
    ]