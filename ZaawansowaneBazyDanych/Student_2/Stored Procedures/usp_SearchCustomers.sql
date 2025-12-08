create procedure Student_2.usp_SearchCustomers
    @FirstName nvarchar(50) = null,
    @LastName K2_surname = null,
    @CustomerID int = null,
    @EmailAddress nvarchar(50) = null
as
begin
    select * from s231712.Customer
    where
        (FirstName = @FirstName or @FirstName is null)
        and (LastName = @LastName or @LastName is null)
        and (CustomerID = @CustomerID or @CustomerID is null)
        and (EmailAddress = @EmailAddress or @EmailAddress is null);
end;