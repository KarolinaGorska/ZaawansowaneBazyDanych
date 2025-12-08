create function Student_2.ufn_ProductsPriceComparison
(
    @ProductsJson nvarchar(max)
)
returns table
as
return
(
    select
        cast(json_value(p.value, '$.ProductID') as int) as ProductID,
        json_value(p.value, '$.Name') as Name,
        cast(json_value(p.value, '$.Price') as decimal(18,2)) as Price,
        Student_2.ufn_IsPriceHigherThanCurrent(p.value) as IsPriceHigher
    from OPENJSON(@ProductsJson) as p
);