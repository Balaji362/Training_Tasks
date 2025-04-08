import sys
def numbers(n):
    return range(0,n)

s=numbers(n=int(input("enter the range")))
print(*s)

print(sys.getsizeof(s))