# class clsss:
#     def function(a):
       
#         print(a)


# function(10)

# class Protected:
#     def __init__(s):
#         s._age = 30 
#          # Protected attribute

#     def display_age(s):
#         print(s._age)
#         print(obj._age)  # Accessible in subclass

# obj = Protected()
# obj.display_age()

# print(obj._age)

# class car:
#     '''
#       this is a class and the name is car
#   '''
#     def __init__(self,modelname, year):
#         self.modelname = modelname
#         self.year = year
#     def display(self, model_name):
#       self.model_name = model_name
#       ''' hint for specific function in car class '''
#       print(self.modelname,self.year, model_name)

# c1 = car('r',2016)
# c1.display('yes')

# class A:
#    def __init__(self, a):
#        self.a = a
#    def __lt__(self, other):
#        if(self.a < other.a):
#            return "ob1 is less than ob2"
#        else:
#            return f"{other.a} is less than {self.a}"

#    def __eq__(self, other):
#        if(self.a == other.a):
#            return "Both are equal"
#        else:
#            return "Not equal"

#    def __sub__(self, other):
#         print("calling __sub__")
#         return self.a + other.a

# ob1 = A(2)
# ob2 = A(3)
# print(ob1 < ob2)

# object_1 = A('z')
# object_2 = A('a')
# print("sample",object_1 < object_2)


# ob3 = A(4)
# ob4 = A(4)
# print(ob3 == ob4)

# object_3 = A('4')
# object_4 = A(4)
# print(object_3 == object_4)

# ob5 = A(34)
# ob6 = A(66)
# print(ob5.__sub__(ob6))

# ob7 = A('34')
# ob8 = A('66')
# print(ob7.__sub__(ob8))

# ob7 = A('34')
# ob8 = A('66')
# print(ob5 - ob6)
# print(ob7 - ob8)

# class Person:
#     def __init__(self, name, age):
#         self.name = name
#         self.age = age

#     def __str__(self):
#         return f"I'm {self.name}, and I'm {self.age} years old."
  
# j1=Person('balaji',23)

# print(j1)

# class A:
#     def __init__(self):
#         print("In class A")

# class B(A):
#     def __init__(self):
#         print("In class B")

# class C(A):
#     def __init__(self):
#         B.__init__(self)



# r = C()


# Python program to illustrate property() function

# Python program to illustrate @property decorator
# class Person:
#     def __init__(self, name):
#         self._name = name

#     @property
#     def names(self):
#         print('Getting name...')
#         return self._name

#     @names.setter
#     def names(self, value):
#         print('Setting name to:', value)
#         self._name = value

#     @names.deleter
#     def names(self):
#         print('Deleting name...')
#         del self._name

# p = Person('David')
# print(p.names)
# p.names = 'Rocky'
# del p.names
class Person:
    def __init__(self, name, age):
        self.name = name
        self.age = age

    def display(self):
        return f"I'm {self.name}, and I'm {self.age} years old."
    
jane = Person("Jane Doe", 25)
print(jane.display)