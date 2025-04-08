# def my_range(start, stop):

#     while start < stop:
#         yield start
#         start += 1
   

# for num in my_range(1,7): 
#     print(num)


def my_range(start,stop,step):

    if stop == 0:
        print("The stop cannot be zero")
    else:
        return[i for i in range(start,stop,step)]

for num in my_range(2,20,2):
    print(num)
