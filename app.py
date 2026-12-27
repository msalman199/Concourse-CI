#!/usr/bin/env python3
"""
Simple Python application for Concourse CI testing
"""

def hello_world():
    return "Hello, World from Concourse CI!"

def add_numbers(a, b):
    return a + b

if __name__ == "__main__":
    print(hello_world())
    print(f"2 + 3 = {add_numbers(2, 3)}")

def multiply_numbers(a, b):
    """Multiply two numbers"""
    return a * b
