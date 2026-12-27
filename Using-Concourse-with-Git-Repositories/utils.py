"""
Utility functions for the sample application
"""

def format_greeting(name):
    """Format a personalized greeting"""
    return f"Hello, {name}! Welcome to Concourse CI!"

def calculate_average(numbers):
    """Calculate average of a list of numbers"""
    if not numbers:
        return 0
    return sum(numbers) / len(numbers)
