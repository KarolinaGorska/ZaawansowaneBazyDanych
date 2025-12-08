
create procedure Student_2.usp_AddNewProduct
    @Name nvarchar(50),
    @ProductCategoryID int,
    @ListPrice money,
    @Quantity int
as
begin
    set NOCOUNT on;
    set XACT_ABORT on;

    if @ListPrice <= 0
    begin
        ;throw 51001, 'Cena produktu musi być większa od zera.', 1;
    end

    if @Quantity < 0
    begin
        ;throw 51002, 'Ilość w magazynie nie może być ujemna.', 1;
    end

    begin try
        begin tran;

            declare @NewProductID int;
            declare @ProductNum nvarchar(25) = left(@Name, 3) + '-' + cast(NEWID() as nvarchar(20));

            insert into SalesLT.Product (Name, ProductNumber, StandardCost, ListPrice, ProductCategoryID, SellStartDate)
            values (@Name, @ProductNum, @ListPrice * 0.6, @ListPrice, @ProductCategoryID, getdate());

            set @NewProductID = SCOPE_IDENTITY();

            insert into SalesLT.ProductInventory (ProductID, Quantity)
            values (@NewProductID, @Quantity);

        commit tran;
    end try
    begin catch
        if @@TRANCOUNT > 0
            rollback tran;

        ;throw;
    end catch
end;