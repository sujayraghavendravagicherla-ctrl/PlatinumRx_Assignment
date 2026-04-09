import sys

def convert_minutes(minutes):
    hours = minutes // 60
    r_minutes = minutes % 60

    result = ""

    if hours:
        if hours == 1:
            result += "1hr"
        else:
            result += f"{hours} hrs"

    if r_minutes:
        if result:
            result += " "
        if r_minutes == 1:
            result += "1 minute"
        else:
            result += f"{r_minutes} minutes"

    return result


if __name__ == "__main__":
    user_input = input("Enter the minutes: ").strip()
    try:
        minutes = int(user_input)
    except ValueError:
        print("Please enter a valid whole number for minutes.")
        sys.exit(1)

    print(convert_minutes(minutes))
