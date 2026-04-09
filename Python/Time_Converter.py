def convert_minutes_to_readable(minutes):
    if minutes < 0:
        return "Invalid: Minutes cannot be negative"
    
    hours = minutes // 60
    remaining_minutes = minutes % 60
    
    if hours == 0:
        return f"{remaining_minutes} minutes"
    elif remaining_minutes == 0:
        return f"{hours} hrs"
    else:
        return f"{hours} hrs {remaining_minutes} minutes"

user_input = int(input("Enter minutes to convert: "))
print(f"Result: {convert_minutes_to_readable(user_input)}")