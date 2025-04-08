a = 10
b = 15


print(a and b)
print(b and a) # 10 - return last true value

# Tried with falsey values
my_list = []
my_set = {}
my_tuple = ()

print(my_list or my_set and my_tuple) # [] - return first false value
print(a and my_set and my_tuple) # {} - return first false value
print( None and False )

print('Tamil' and 'English' and 'Malayalam' or 'Hindi')