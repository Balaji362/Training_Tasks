num = 1234
reversed_num = 0

while num != 0:
    digit = num % 10
    reversed_num = reversed_num * 10 + digit
    num //= 10

print("Reversed Number: " + reversed_num)

# def reverse_recursive(num, reversed_num=0):
#     if num == 0:
#         return reversed_num
#     digit = num % 10
#     return reverse_recursive(num // 10, reversed_num * 10 + digit)

# number = 12345
# output = reverse_recursive(number)
# print("Reversed Number", output)