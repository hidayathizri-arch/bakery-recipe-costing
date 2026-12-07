# Bakery Recipe Costing

A SQL Server portfolio project that calculates ingredient costs for Fudgy Brownies and Salt Bread.

## Analysis

- Ingredient cost per batch
- Total ingredient cost per batch and per unit
- Impact of a 15% increase in butter prices

## Key finding

A 15% increase in butter prices raises the ingredient cost of Salt Bread by Rp5,175 per batch, or Rp646.88 per roll.

## How to run

1. Create a database named `BakeryCosting` in SQL Server Management Studio.
2. Import the three CSV files in `data/` as `dbo.Recipes`, `dbo.Ingredients`, and `dbo.Recipe_Ingredients`.
3. Set `Cost_Per_Unit` to `decimal(18,4)` and check that Coffee Powder imports as `612.2222`.
4. Open `analysis.sql`, select the `BakeryCosting` database, and run the queries.