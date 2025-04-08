n = int(input("enter the range:"))
count=0

for i in range(1,n+1):
    for j in range(1,i+1):
        if i%j == 0:
            count=count + 1

    if(count == 2):
        print(i)
    count=0

n=int(input("enter the range"))
for num in range(2,n):
    prime = True
    for i in range(2,num):
        if (num%i==0):
            prime = False
    if prime:
       print (num)
