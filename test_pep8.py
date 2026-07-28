"""Simple calculator module for PEP 8 demonstration."""


def calculate_sum(first_number, second_number):
    """Return the sum of two numbers."""
    return first_number + second_number


def main():
    """Run the main calculation."""
    x_value = 5
    y_value = 10
    result = calculate_sum(x_value, y_value)
    print(f"Sum of {x_value} and {y_value} is: {result}")


if __name__ == "__main__":
    main()
