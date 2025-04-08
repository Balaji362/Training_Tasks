my_list = [12,58,76,9977]
print("The list is : ")
print(my_list)
my_result = []
for elem in my_list:
   sum_val = 0
   for digit in str(elem):
      sum_val += int(digit)
   my_result+=[sum_val]
print ("The result after adding the digits is : " )
print(my_result)


# def sum_of_list(lst):
#    result=[]
#    for num in lst:
#       if num<0:
#          num=-num
#       sum=0
#       while num>0:
#          digit=num%10
#          sum=digit+sum
#          num=num//10
#       result+=[sum]
#    return result

# print(sum_of_list([22,58,86,65]))

 