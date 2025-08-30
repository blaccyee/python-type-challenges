# Python Type Challenges

This repository contains Python type challenge exercises from [Python Type Challenges](https://python-type-challenges.zeabur.app/).

## About

Python Type Challenges is a collection of exercises designed to help you practice and improve your Python type annotation skills. These challenges cover various aspects of Python's type system, from basic concepts to advanced patterns.

## Structure

The challenges are organized into two difficulty levels:

### Basic
- `any.py` - Working with the `Any` type
- `dict.py` - Dictionary type annotations
- `final.py` - Final types and constants
- `kwargs.py` - Keyword arguments typing
- `list.py` - List type annotations
- `optional.py` - Optional types
- `parameter.py` - Function parameter typing
- `return.py` - Return type annotations
- `tuple.py` - Tuple type annotations
- `typealias.py` - Type aliases
- `union.py` - Union types
- `variable.py` - Variable type annotations

### Intermediate
- `await.py` - Async/await typing
- `callable.py` - Callable types
- `class-var.py` - Class variables
- `decorator.py` - Decorator typing
- `empty-tuple.py` - Empty tuple types
- `generic.py` - Generic types (part 1)
- `generic2.py` - Generic types (part 2)
- `generic3.py` - Generic types (part 3)
- `instance-var.py` - Instance variables
- `literal.py` - Literal types
- `literalstring.py` - Literal string types
- `self.py` - Self type annotations
- `typed-dict.py` - Typed dictionaries (part 1)
- `typed-dict2.py` - Typed dictionaries (part 2)
- `typed-dict3.py` - Typed dictionaries (part 3)
- `unpack.py` - Type unpacking

## Getting Started

1. Visit [Python Type Challenges](https://python-type-challenges.zeabur.app/)
2. Choose a challenge from the list
3. Try to solve it in your local environment
4. Check your solution against the expected types

## Development

### Type Checking

This repository includes automated type checking using mypy. You can run type checking in several ways:

#### Using Docker (Recommended)
```bash
make typing
```

**Note**: The `make typing` command will show many type errors because these are intentional type errors in the challenge files. This is expected behavior - mypy is correctly identifying the type issues that the challenges are designed to teach.

#### Using local mypy installation
```bash
# Install mypy first
pip install -r requirements.txt

# Run type checking
make typing-local
```

#### Available Makefile commands
- `make typing` - Run type checking in Docker container
- `make typing-local` - Run type checking locally (requires mypy)
- `make clean` - Remove Docker containers and images
- `make help` - Show available commands

### Continuous Integration

Type checking is automatically run on every push and pull request via GitHub Actions. The CI pipeline:
- Runs on Python 3.12
- Uses mypy for static type analysis
- Checks all Python files in `basic/` and `intermediate/` directories
