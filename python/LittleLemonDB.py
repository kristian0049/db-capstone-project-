from mysql import connector

connection = connector.connect(user = "root", password = "admin", db = "LittleLemonDB")
cursor = connection.cursor()
show_tables_query = "SHOW tables"
cursor.execute(show_tables_query)
results = cursor.fetchall()
print(results)

sql = """SELECT
CONCAT(c.First_Name, " ", c.Last_Name) as FullName,
c.Address_name,
c.Telephone,
c.Email
FROM Customers AS c
INNER JOIN Orders o ON o.CustomerID = c.CustomerID
WHERE Total_cost > 60"""

cursor.execute(sql)
results = cursor.fetchall()
for row in results:
    print(row)
