USE Experifo_Labs;

-- Query 1: Top 5 highest rated restaurants
SELECT 
    Restaurant_Name, 
    Rating, 
    Number_of_Reviews
FROM 
    restaurants
ORDER BY 
    Rating DESC, 
    Number_of_Reviews DESC
LIMIT 5;


-- Query 3: Restaurants with more than one cuisine tag
SELECT 
    Restaurant_Name, 
    Cuisines
FROM 
    restaurants
WHERE 
    Cuisines LIKE '%;%' OR Cuisines LIKE '%,%';
    
    
-- Query 4: Highest priced menu item via a relational cross-join
-- (Maps your active 'menu_dataset' rows to your master 'restaurants' entries)
SELECT 
    r.Restaurant_Name,
    m.Item_Name,
    m.Menu_Category,
    m.Price AS premium_price
FROM 
    menu_dataset m
JOIN 
    restaurants r ON m.Restaurant_Name = r.Restaurant_Name
ORDER BY 
    m.Price DESC
LIMIT 1;


-- Query 2: Average cost-for-two by cuisine segment
SELECT 
    Cuisines AS cuisine_segment, 
    ROUND(AVG(Cost_for_Two), 2) AS average_cost_for_two
FROM 
    restaurants
GROUP BY 
    Cuisines
ORDER BY 
    average_cost_for_two DESC;