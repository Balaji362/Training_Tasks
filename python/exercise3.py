def palindrome(str):
    for i in range(0,int(len(str)/2)):
        if str[i] != str[len(str)-1-i]:
            return False
        return True

s=palindrome(input("enter the string:"))

if s:
    print("Given string is a palindrome")
else:
    print("Given string is not a palindrome")


string = input("Enter the string")



str=input("entrer the string")
revstr=""

for i in str:

    revstr = i + revstr
if str == revstr:
    print("the given string is palindrome")
else:
    print("the given string is not a palindrome")