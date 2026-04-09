def remove_duplicates_using_loop(input_string):
    result = ""
    for char in input_string:
        if char not in result:
            result += char
    
    return result
user_input=input("Enter a string to remove the duplicates")
print(f"Result:{remove_duplicates_using_loop(user_input)}")