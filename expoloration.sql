WITH RegionalSales AS (
    SELECT 
        s.SalesOrderID,
        s.OrderDate,
        s.ShipDate,
        s.TotalDue,
        -- Calculate shipping delay in days
        EXTRACT(DAY FROM (s.ShipDate - s.OrderDate)) AS ShippingDelayDays,
        ROW_NUMBER() OVER (PARTITION BY s.CustomerID ORDER BY s.OrderDate DESC) as OrderRank
    FROM sales.salesorderheader s
    WHERE s.ShipDate IS NOT NULL
)
SELECT 
    AVG(ShippingDelayDays) AS AvgShippingDelay,
    SUM(TotalDue) AS TotalRevenue,
    COUNT(SalesOrderID) AS TotalOrders
FROM RegionalSales;