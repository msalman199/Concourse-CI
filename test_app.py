#!/usr/bin/env python3
"""
Unit tests for the sample application
"""

import unittest
from app import hello_world, add_numbers, multiply_numbers
from utils import format_greeting, calculate_average

class TestApp(unittest.TestCase):
    
    def test_hello_world(self):
        result = hello_world()
        self.assertEqual(result, "Hello, World from Concourse CI!")
    
    def test_add_numbers(self):
        result = add_numbers(2, 3)
        self.assertEqual(result, 5)
        
        result = add_numbers(-1, 1)
        self.assertEqual(result, 0)

    def test_multiply_numbers(self):
        result = multiply_numbers(5, 4)
        self.assertEqual(result, 20)
        
        result = multiply_numbers(-2, 3)
        self.assertEqual(result, -6)

class TestUtils(unittest.TestCase):
    
    def test_format_greeting(self):
        result = format_greeting("Alice")
        self.assertEqual(result, "Hello, Alice! Welcome to Concourse CI!")
    
    def test_calculate_average(self):
        result = calculate_average([1, 2, 3, 4, 5])
        self.assertEqual(result, 3.0)
        
        result = calculate_average([])
        self.assertEqual(result, 0)

if __name__ == "__main__":
    unittest.main()
