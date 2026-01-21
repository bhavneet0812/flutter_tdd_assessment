# String Calculator - TDD Kata

A Flutter/Dart implementation of the String Calculator TDD Kata for Incubyte's assessment.

## Problem Statement

Implement a simple String calculator with a method signature:

```dart
int add(String numbers)
```

### Input
A string of comma-separated numbers

### Output
An integer, sum of the numbers

### Requirements

1. **Empty string**: `""` should return `0`
2. **Single number**: `"1"` should return `1`
3. **Two numbers**: `"1,5"` should return `6`
4. **Any amount**: Handle any count of numbers
5. **Newlines**: `"1\n2,3"` should return `6`
6. **Custom delimiters**: `"//;\n1;2"` should return `3`
7. **Negative numbers**: Should throw exception: `"negative numbers not allowed -1,-2"`

## TDD Process

Each feature has been developed following strict TDD principles:
- Red: Write failing test
- Green: Implement minimal code to pass
- Refactor: Improve code quality

Each step is committed separately to show the evolution of the code.

## Running Tests

```bash
flutter test
```

## Development Timeline

- **Step 1**: Empty string handling
- **Step 2**: Single number parsing
- **Step 3**: Two comma-separated numbers
- **Step 4**: Multiple numbers
- **Step 5**: Newline separator support
- **Step 6**: Custom delimiter support
- **Step 7**: Negative number validation

## Technologies Used

- **Language**: Dart
- **Framework**: Flutter (for testing framework)
- **Testing**: flutter_test
