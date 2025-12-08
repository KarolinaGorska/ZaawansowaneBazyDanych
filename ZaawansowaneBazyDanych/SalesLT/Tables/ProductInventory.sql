CREATE TABLE [SalesLT].[ProductInventory] (
    [ProductID]    INT      NULL,
    [Quantity]     INT      NULL,
    [ModifiedDate] DATETIME DEFAULT (getdate()) NULL
);

