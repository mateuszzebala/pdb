CREATE OR ALTER VIEW dbo.vw_OrderSummary
AS
SELECT
    o.OrderID,
    o.OrderDate,
    o.RequiredDate,
    COALESCE(c.CompanyName, i.FirstName + N' ' + i.LastName) AS Customer,
    st.Name AS Status,
    SUM(od.Quantity) AS TotalQuantity,
    CAST(SUM(od.Quantity * pp.UnitPrice * (1 - o.Discount / 100)) AS DECIMAL(12, 2)) AS NetValue,
    CAST(SUM(od.Quantity * pp.UnitPrice * (1 - o.Discount / 100) * (1 + vr.VatRate / 100)) AS DECIMAL(12, 2)) AS GrossValue,
    CAST(CASE WHEN o.PaymentDate IS NULL THEN 0 ELSE 1 END AS BIT) AS IsPaid
FROM dbo.Orders o
LEFT JOIN dbo.Companies c ON c.CustomerID = o.CustomerID
LEFT JOIN dbo.Individuals i ON i.CustomerID = o.CustomerID
LEFT JOIN dbo.OrderStatuses os ON os.OrderID = o.OrderID AND os.ValidTo IS NULL
LEFT JOIN dbo.OrderStatusTypes st ON st.StatusID = os.StatusID
JOIN dbo.OrderDetails od ON od.OrderID = o.OrderID
JOIN dbo.Products p ON p.ProductID = od.ProductID
LEFT JOIN dbo.ProductPrices pp ON pp.ProductID = od.ProductID
    AND pp.ValidFrom <= o.OrderDate
    AND (pp.ValidTo IS NULL OR pp.ValidTo > o.OrderDate)
LEFT JOIN dbo.ProductCategoryVatRates vr ON vr.CategoryID = p.CategoryID
    AND vr.ValidFrom <= o.OrderDate
    AND (vr.ValidTo IS NULL OR vr.ValidTo > o.OrderDate)
GROUP BY
    o.OrderID, o.OrderDate, o.RequiredDate, o.PaymentDate,
    c.CompanyName, i.FirstName, i.LastName, st.Name;
GO
