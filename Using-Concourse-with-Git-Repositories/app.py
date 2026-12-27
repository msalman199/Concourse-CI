#!/usr/bin/env python3
"""
Simple Python application for Concourse CI testing
"""

from utils import format_greeting, calculate_average

def hello_world():
    return "Hello, World from Concourse CI!"

def add_numbers(a, b):
    return a + b

def multiply_numbers(a, b):
    """Multiply two numbers"""
    return a * b

if __name__ == "__main__":
    print(hello_world())
    print(f"2 + 3 = {add_numbers(2, 3)}")
    print(f"5 * 4 = {multiply_numbers(5, 4)}")
    print(format_greeting("Concourse User"))
    
    numbers = [1, 2, 3, 4, 5]
    print(f"Average of {numbers} = {calculate_average(numbers)}")
