def flatten_list(nested_list):

    def flatten(lst):
        for item in lst:
            if isinstance(item, list):
                flatten(item)
            else:
                flat_list.append(item)

    flat_list = []
    flatten(nested_list)
    return flat_list
nested_list = [[1, [2, 3,4]],5]
flat_list = flatten_list(nested_list)
print(flat_list)



flatlist = [] 
def removestings(nested_list):
    for i in nested_list:
        if type(i) == list:
            removestings(i)
        else:
            flatlist.append(i)
nested_list= [1, 3, [5, 7, [9], [10]]], 11, 13, [15, [17]]


removestings(nested_list)
print('Flat list:', flatlist)

