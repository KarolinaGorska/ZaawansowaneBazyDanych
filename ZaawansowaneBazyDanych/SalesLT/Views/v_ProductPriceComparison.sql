create view SalesLT.v_ProductPriceComparison
as
select
    p.ProductID,
    p.Name,
    p.ListPrice as CurrentPrice
from SalesLT.Product p;