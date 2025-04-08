n = int(input("Enter the range"))
even= []
odd = []
for i in range(n):
    if i%2 == 0:
        even = even + [i]
    else:
        odd = odd + [i]
    
print(even)
print(odd)


def oddandeven(n):
    even= []
    odd = []
    for i in range(n):
        if i%2 == 0:
            even = even + [i]
        else:
            odd = odd + [i]
            
    print(f"evenlist{even}")
    print(f"oddlist{odd}")
    

oddandeven(20)
        



