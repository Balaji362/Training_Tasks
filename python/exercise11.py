def remove_middle_element(arr):

    n=len(arr)
    middle=n//2

    if n%2 == 0:
        del arr[middle-1]
                
    else:
        del arr[middle]

    print(arr)
    
    
remove_middle_element([1,2,4,5,7])


# arr=[1,2,3,4,5,6,7]

# n=len(arr)

# mid = n//2

# new_arr=[]

# for i in range(len(arr)):
#     if i != mid:
#         new_arr+=[arr[i]]

# print(new_arr)