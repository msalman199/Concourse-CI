#!/usr/bin/env python3
"""Unit tests for the calculator application."""

import sys
import os
sys.path.append(os.path.join(os.path.dirname(__file__), '..', 'src'))

from app import add, subtract, multiply, divide

def test_add():
    assert add(2, 3) == 5
    assert add(-1, 1) == 0
    print("Addition tests passed")

def test_subtract():
    assert subtract(5, 3) == 2
    assert subtract(0, 5) == -5
    print("Subtraction tests passed")

def test_multiply():
    assert multiply(4, 5) == 20
    assert multiply(-2, 3) == -6
    print("Multiplication tests passed")

def test_divide():
    assert divide(10, 2) == 5
    assert divide(7, 2) == 3.5
    print("Division tests passed")

if __name__ == "__main__":
    test_add()
    test_subtract()
    test_multiply()
    test_divide()
    print("All tests passed!")
