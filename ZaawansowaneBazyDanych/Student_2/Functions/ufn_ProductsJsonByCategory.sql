create function Student_2.ufn_ProductsJsonByCategory
(
    @CategoryName nvarchar(50)
)
returns nvarchar(max)
as
begin
    declare @Result nvarchar(max);

    select @Result = (
        select 
            p.ProductID,
            p.Name,
            p.Color,
            p.ListPrice
        from SalesLT.Product p
        join SalesLT.ProductCategory pc
            on p.ProductCategoryID = pc.ProductCategoryID
        where pc.Name = @CategoryName
        FOR JSON AUTO
    );

    return @Result;
end;