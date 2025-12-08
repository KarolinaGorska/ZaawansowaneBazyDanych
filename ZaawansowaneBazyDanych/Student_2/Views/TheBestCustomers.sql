create view Student_2.TheBestCustomers
as
with CustomerTotals as (
    select 
        c.CustomerID,
        c.FirstName,
        c.LastName,
        sum(soh.TotalDue) as TotalSpent,
        count(*) as OrderCount
    from s231712.Customer c
    join SalesLT.SalesOrderHeader soh
        on c.CustomerID = soh.CustomerID
    group by c.CustomerID, c.FirstName, c.LastName
)
select top 10
    CustomerID,
    FirstName,
    LastName,
    TotalSpent,
    OrderCount
from CustomerTotals
order by TotalSpent desc;