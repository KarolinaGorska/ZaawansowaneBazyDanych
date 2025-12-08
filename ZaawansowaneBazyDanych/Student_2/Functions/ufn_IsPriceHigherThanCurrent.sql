create function Student_2.ufn_IsPriceHigherThanCurrent
(
    @ProductJson nvarchar(max)
)
returns nvarchar(5)
as
begin
    declare @ProductID int;
    declare @Price decimal(18,2);
    declare @CurrentPrice decimal(18,2);

    set @ProductID = cast(json_value(@ProductJson, '$.ProductID') as int);
    set @Price = cast(json_value(@ProductJson, '$.Price') as decimal(18,2));

    select @CurrentPrice = ListPrice from SalesLT.Product
    where ProductID = @ProductID;

    return case
               when @Price > @CurrentPrice then 'true' 
               else 'false' 
           end;
end;