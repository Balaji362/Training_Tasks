import sys

def normal():
  return [i for i in range(10)]

def generator():
  for i in range(10):
    yield i

print(sys.getsizeof(normal()))
print(sys.getsizeof(generator()))

