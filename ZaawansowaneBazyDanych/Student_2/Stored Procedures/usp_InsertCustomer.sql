
create procedure Student_2.usp_InsertCustomer
    @NameStyle bit,
    @FirstName nvarchar(50),
    @LastName K2_surname,
    @EmailAddress nvarchar(50),
    @PasswordHash varchar(128),
    @PasswordSalt varchar(10)
as
begin
    set nocount on;

    declare @IsDuplicate bit;
    set @IsDuplicate = Student_2.fn_CheckCustomerExists(@EmailAddress);

    if @IsDuplicate = 1
    begin
        ;throw 50001, 'Błąd: Użytkownik o podanym adresie Email już istnieje w bazie.', 1;
    end

    insert into s231712.Customer (
        NameStyle, 
        FirstName, 
        LastName, 
        EmailAddress, 
        PasswordHash, 
        PasswordSalt
    )
    values (
        @NameStyle, 
        @FirstName, 
        @LastName, 
        @EmailAddress, 
        @PasswordHash, 
        @PasswordSalt
    );
end;