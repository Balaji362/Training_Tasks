def countstring(s):
    result = ""
    count = 1

    for i in range(1,len(s)):
        if s[i] == s[i-1]:
            count= count+1
        else:
            result += s[i-1] + str(count)
            count = 1
    
    result+=s[i-1] + str(count)

    return result
    
print(countstring("aabbbbeeeeffff"))


# def countstring(s):
#     result=[]
#     count=1

#     for i in range (1,len(s)):
#         if s[i] == s[i-1]:
#             count=count+1
#         else:
#             result.append(s[i-1]+str(count))
#             count =  1
#     result.append(s[i-1]+str(count))

#     return ''.join(result)
# print(countstring("aaaaabbbccc"))
    