import mysql.connector
conn=mysql.connector.connect(
    host="localhost",
    user="root",
    password="Keerthiga@2005",
    database="product",
)
count=1
while True:
    n=int(input("enter your choice:"))
    count=0
    if(n==1):
        cursor=conn.cursor()
        cursor.execute("SELECT COUNT(ID) FROM product")
        result=cursor.fetchone()
        count=result[0]+1
        print("add product")
        cursor=conn.cursor()
        ab=("select count()")
        d1=input("enter product name:")
        d2=input("enter category:")
        d3=input("enter price:")
        d4=input("enter quantity:")
        sql=("insert into product values(%s,%s,%s,%s,%s)")
        data=(count,d1,d2,d3,d4)
        cursor.execute(sql,data)
        conn.commit()
    elif(n==2):
        print("view product")
        cursor=conn.cursor()
        sql=("select * from product")
        #data=(n,)
        cursor.execute(sql)
        for row in cursor:
            print(row)
    elif(n==3):
        print("search product")
        n=input("enter search id:")
        cursor=conn.cursor()
        sql=("select * from product where id=%s")
        data=(n,)
        cursor.execute(sql,data)
        result=cursor.fetchone()
        for row in result:
            print(row)
        conn.close()
    elif(n==4):
        print("update price")
        id=input("enter id:")
        price=input("enter new price:")
        cursor=conn.cursor()
        sql=("update product set price=%s where id=%s")
        data=(price,id)
        cursor.execute(sql,data)
        conn.commit()
        print("update sucessfully")
    elif(n==5):
        print("purchase stock")
        quantity = int(input("Enter quantity to purchase:"))
        sid = input("Enter ID: ")
        cursor=conn.cursor()
        sql=("update product set quantity=quantity+%s where id=%s")
        data=(quantity,sid)
        cursor.execute(sql,data)
        conn.commit()
    elif(n==6):
        print("sell stock")
        a=int(input("sell:"))
        b=int(input("enter stock id:"))
        cursor=conn.cursor()
        sql=("update product set quantity=quantity-%s where id=%s")
        data=(a,b)
        cursor.execute(sql,data)
        conn.commit()
    elif(n==7):
        print("available stock")
        d=int(input("product id:"))
        cursor=conn.cursor()
        sql=("select quantity from product where id=%s")
        data=(d,)
        cursor.execute(sql,data)
        result=cursor.fetchone()
        if result:
            print(result[0])
        else:
            print("no")
    elif(n==8):
        cursor=conn.cursor()
        sql=("select sum(price*quantity)as total from product")
        cursor.execute(sql)
        result=cursor.fetchone()
        print(result)
    elif(n==9):
        g=int(input("product id:"))
        cursor=conn.cursor()
        sql=("delete from product where id=%s")
        cursor.execute(sql,(g,))
        conn.commit()  
    