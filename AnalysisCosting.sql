-- Cost of each ingredient per batch --
SELECT
    r.Recipe_Name,
    i.Ingredient_Name,
    ri.QTY_Ingredient,
    i.Cost_Per_Unit,
    ri.QTY_Ingredient * i.Cost_Per_Unit AS Ingredient_Cost
FROM dbo.Recipe_Ingredients AS ri
JOIN dbo.Recipes AS r
    ON ri.RecipeID = r.RecipeID
JOIN dbo.Ingredients AS i
    ON ri.IngredientID = i.IngredientID
ORDER BY r.RecipeID, i.Ingredient_Name;

--Ingredient cost per unit for each recipe--
SELECT
	r.Recipe_Name,
	r.Yield_qty,
	CAST(SUM(ri.QTY_Ingredient * i.Cost_Per_Unit) AS decimal(18, 2))
		AS Batch_Ingredient_Cost,
	CAST(
		SUM(ri.QTY_Ingredient * i.Cost_Per_Unit) / NULLIF(r.Yield_qty, 0)
		AS decimal(18, 2)
	) AS Ingredient_Cost_Per_Unit
FROM dbo.Recipe_Ingredients AS ri
JOIN dbo.Recipes AS r ON r.RecipeID = ri.RecipeID
JOIN dbo.Ingredients AS i ON i.IngredientID = ri.IngredientID
GROUP BY r.RecipeID, r.Recipe_Name, r.Yield_qty;

--Recipe affected by a 15% increase in butter prices--
SELECT
    r.Recipe_Name,
    CAST(SUM(ri.QTY_Ingredient * i.Cost_Per_Unit)
        AS decimal(18, 2)) AS Current_Batch_Cost,
    CAST(SUM(ri.QTY_Ingredient * i.Cost_Per_Unit *
        CASE WHEN i.Ingredient_Name = 'Butter' THEN 1.15 ELSE 1 END)
        AS decimal(18, 2)) AS New_Batch_Cost,
    CAST(SUM(
        CASE WHEN i.Ingredient_Name = 'Butter'
            THEN ri.QTY_Ingredient * i.Cost_Per_Unit * 0.15
            ELSE 0
        END
    ) AS decimal(18, 2)) AS Batch_Cost_Increase
FROM dbo.Recipe_Ingredients AS ri
JOIN dbo.Recipes AS r ON r.RecipeID = ri.RecipeID
JOIN dbo.Ingredients AS i ON i.IngredientID = ri.IngredientID
GROUP BY r.RecipeID, r.Recipe_Name
ORDER BY Batch_Cost_Increase DESC;