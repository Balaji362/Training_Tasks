def displayName(name):
  return name=="arun"
names=["arun","akash","sakthi"]
result = filter(displayName,names)
print(list(result))