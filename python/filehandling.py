import os
import shutil

print(os.getcwd())
os.chdir('/home/mitrah211/Downloads/python')


file_write = open('test.txt','w')
file_write.write("The file.seek() method is used to change the file's current position or cursor in a file.")
file_write.close()

se = open("test.txt",'a+')
se.write("The combined operation works properly")
se.seek(10)
se_words = se.read()
print(se_words)
se.close()



file_read = open('test.txt','r')
print(file_read.read(4))
print(file_read.tell())
file_read.close()
