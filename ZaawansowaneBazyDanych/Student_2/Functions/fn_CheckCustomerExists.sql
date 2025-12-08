create function Student_2.fn_CheckCustomerExists
(
    @EmailAddress nvarchar(50)
)
returns bit
as
begin
    declare @Exists bit = 0;
    if exists (select 1 from s231712.Customer where EmailAddress = @EmailAddress)
    begin
        set @Exists = 1;
    end
    return @Exists;
end;