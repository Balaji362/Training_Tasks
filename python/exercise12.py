import math
def perfectsquare(num):
    if num<1:
        return False
    else:   
        sqrt=math.sqrt(num)
        squared=sqrt*sqrt
        return squared == num
    
print(perfectsquare(49))


# def perfectsquare(num):
#     if num<1:
#         return False
#     else:   
#         sqrt=num**0.5
#         squared=sqrt*sqrt
#         return squared == num
    
# print(perfectsquare(49))







