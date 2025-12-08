create procedure Student_2.usp_UpdateCustomer
    @CustomerID int,
    @FirstName nvarchar(50),
    @LastName K2_surname,
    @EmailAddress nvarchar(50)
as
begin
    set nocount on;

    update s231712.Customer
    set
        FirstName = @FirstName,
        LastName = @LastName,
        EmailAddress = @EmailAddress,
        ModifiedDate = getdate()
    where CustomerID = @CustomerID;

    if @@ROWCOUNT = 0
    begin
        ;throw 51000, 'Błąd: Dany rekord nie istnieje.', 1;
    end
end;