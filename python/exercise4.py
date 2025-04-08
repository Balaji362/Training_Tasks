def factorial(n):
    if n==0:
        return 1
    else:
       return n*factorial(n-1)

result=factorial(1)
print(result)


num = int(input("Enter the number"))

fact= 1

for i in range(1, num + 1):
    fact = fact * i

print(f"The factorial of {num} is {fact}")
