#!/usr/bin/env python3
"""Simple calculator application for pipeline demonstration."""

def add(a, b):
    return a + b

def subtract(a, b):
    return a - b

def multiply(a, b):
    return a * b

def divide(a, b):
    if b == 0:
        raise ValueError("Cannot divide by zero")
    return a / b

if __name__ == "__main__":
    print("Calculator Application v1.0.0")
    print("Addition: 5 + 3 =", add(5, 3))
    print("Subtraction: 10 - 4 =", subtract(10, 4))
    print("Multiplication: 6 * 7 =", multiply(6, 7))
    print("Division: 15 / 3 =", divide(15, 3))
