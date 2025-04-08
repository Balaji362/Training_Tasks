# A simple decorator function
def decorator(func):
  
    def wrapper(x):
        print("Before calling the function.")
        if x:
            func()
        print("After calling the function.")
    return wrapper(1)


@decorator
def greet():
    print("Hello, World!")
greet()


