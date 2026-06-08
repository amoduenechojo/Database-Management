USE cape_codd;

SELECT SKU, SKU_Description 
FROM INVENTORY;

SELECT SKU_Description, SKU 
FROM INVENTORY;

SELECT WarehouseID 
FROM INVENTORY;

SELECT DISTINCT WarehouseID 
FROM INVENTORY;

SELECT SKU, SKU_Description, WarehouseID, QuantityOnHand, QuantityOnOrder 
FROM INVENTORY;


SELECT * FROM INVENTORY;

SELECT SKU, SKU_Description 
FROM INVENTORY 
WHERE QuantityOnHand = 0;

SELECT SKU, SKU_Description, WarehouseID 
FROM INVENTORY 
WHERE QuantityOnHand = 0 
ORDER BY WarehouseID ASC;

SELECT SKU, SKU_Description, WarehouseID 
FROM INVENTORY 
WHERE QuantityOnHand > 0 
ORDER BY WarehouseID DESC, SKU ASC;


SELECT SKU, SKU_Description, WarehouseID 
FROM INVENTORY 
WHERE QuantityOnHand = 0 AND QuantityOnOrder > 0 
ORDER BY WarehouseID DESC, SKU ASC;


SELECT SKU, SKU_Description, WarehouseID 
FROM INVENTORY 
WHERE QuantityOnHand = 0 OR QuantityOnOrder = 0 
ORDER BY WarehouseID DESC, SKU ASC;


SELECT SKU, SKU_Description, WarehouseID, QuantityOnHand 
FROM INVENTORY 
WHERE QuantityOnHand > 1 AND QuantityOnHand < 10;

SELECT SKU, SKU_Description, WarehouseID, QuantityOnHand 
FROM INVENTORY 
WHERE QuantityOnHand BETWEEN 2 AND 9;

SELECT DISTINCT SKU, SKU_Description 
FROM INVENTORY 
WHERE SKU_Description LIKE 'Half-Dome%';

SELECT DISTINCT SKU, SKU_Description 
FROM INVENTORY 
WHERE SKU_Description LIKE '%Climb%';

SELECT DISTINCT SKU, SKU_Description 
FROM INVENTORY 
WHERE SKU_Description LIKE '__d%';

SELECT WarehouseID, SUM(QuantityOnHand) AS TotalItemsOnHand
FROM INVENTORY
GROUP BY WarehouseID
ORDER BY TotalItemsOnHand DESC;

select WarehouseID, sum(QuantityOnHand) AS TotalItemsOnHandLT3
from INVENTORY
where QuantityOnHand < 3
group by WarehouseID
order by TotalItemsOnHandLT3 desc;

SELECT inventory.SKU, inventory.SKU_Description, inventory.WarehouseID, warehouse.WarehouseCity, warehouse.WarehouseState
FROM INVENTORY inventory 
JOIN WAREHOUSE warehouse
ON inventory.WarehouseID = warehouse.WarehouseID
WHERE warehouse.WarehouseCity = 'Atlanta' 
OR warehouse.WarehouseCity = 'Bangor' 
OR warehouse.WarehouseCity = 'Chicago';
   
   
SELECT inventory.SKU, inventory.SKU_Description, inventory.WarehouseID, warehouse.WarehouseCity, warehouse.WarehouseState
FROM INVENTORY inventory 
JOIN WAREHOUSE warehouse 
ON inventory.WarehouseID = warehouse.WarehouseID
WHERE warehouse.WarehouseCity IN ('Atlanta', 'Bangor', 'Chicago');

SELECT inventory.SKU, inventory.SKU_Description, inventory.WarehouseID, warehouse.WarehouseCity, warehouse.WarehouseState
FROM INVENTORY inventory 
JOIN WAREHOUSE warehouse 
ON inventory.WarehouseID = warehouse.WarehouseID
WHERE warehouse.WarehouseCity <> 'Atlanta' 
AND warehouse.WarehouseCity <> 'Bangor' 
AND warehouse.WarehouseCity <> 'Chicago';


SELECT inventory.SKU, inventory.SKU_Description, inventory.WarehouseID, warehouse.WarehouseCity, warehouse.WarehouseState
FROM INVENTORY inventory 
JOIN WAREHOUSE warehouse
ON inventory.WarehouseID = warehouse.WarehouseID
WHERE warehouse.WarehouseCity NOT IN ('Atlanta', 'Bangor', 'Chicago');


SELECT (inventory.SKU_Description || ' is located in ' || warehouse.WarehouseCity) AS ItemLocation
FROM INVENTORY inv JOIN WAREHOUSE w 
ON inventory.WarehouseID = warehouse.WarehouseID;


SELECT SKU, SKU_Description, WarehouseID
FROM INVENTORY 
WHERE WarehouseID 
IN (SELECT WarehouseID FROM WAREHOUSE WHERE Manager = 'Lucille Smith');


SELECT invent.SKU, invent.SKU_Description, invent.WarehouseID
FROM INVENTORY invent, WAREHOUSE ware
WHERE invent.WarehouseID = ware.WarehouseID AND ware.Manager = 'Lucille Smith';
