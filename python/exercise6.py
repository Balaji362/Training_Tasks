def move(s):
    hases=[char for char in s if char == '#']
    str=[char for char in s if char != '#']
    return ''.join(hases + str)

result=move("balaji##bala")
print(result)



def movetohash(s):
    hashcount = 0
    result=""
    for i in s:
        if i == '#':
            hashcount+=1
        else:
            result+=i
    
    return '#'*hashcount + result

result=movetohash('#bala###')
print(result)            


