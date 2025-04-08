def reverse_file(x):
    file_read = open(x,'r') 
    content = file_read.read()
    reversefile = content[::-1]
    print(reversefile)

reverse_file("test.txt")

def reverse_file(x):
    file_read = open(x,'r') 
    reversecontent=""
    while True:
        char = file_read.read(1)
        if not char:
            break
        reversecontent = char + reversecontent
    print(reversecontent)

reverse_file("test.txt")



