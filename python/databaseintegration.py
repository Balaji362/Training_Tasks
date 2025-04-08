import mysql.connector

conn = mysql.connector.connect(
    user = "root",
    password = "Balaji@123###",
    host = "localhost",
    database = "orange",
    port = 3306
)

cur = conn.cursor()
# cur.execute("alter table fruit drop column rollno")
# cur.execute("insert into fruit values('ram',25)")
# cur.execute("update fruit set name='krishna' where age=25")
# cur.execute("delete from fruit where name='ravi'")
cur.execute("select * from fruit")
s=[i[0] for i in cur.description]
print(s)

for i in cur.fetchall():
    print(i)
conn.commit()


cur.close()
conn.close()