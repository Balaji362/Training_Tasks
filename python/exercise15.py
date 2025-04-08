# string=input("Enter string:")
# vowels=0
# for i in string:
#       if(i=='a' or i=='e' or i=='i' or i=='o' or i=='u' or i=='A' or i=='E' or i=='I' or i=='O' or i=='U'):
#             vowels=vowels+1
# print("Number of vowels are:")
# print(vowels)


str=input("enter the string")

list=['a','e','i','o','u','A','E','I','O','U']
count=0
for i in str:
      if i in list:
            count+=1


print(count)
      