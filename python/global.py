local_variable = 10
def localVariableFunction():
  global local_variable
  local_variable = 50
  local_variable = 30
  print(local_variable)
localVariableFunction()

def yes():
  # local_variable = 20
  print("result--->",local_variable)
yes()

