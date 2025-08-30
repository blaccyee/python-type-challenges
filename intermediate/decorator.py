"""
TODO:

Define a decorator that wraps a function and returns a function with the same signature.
"""

from typing import Callable


def decorator[T: Callable](func: T) -> T:
    return func


@decorator
def foo(a: int, *, b: str) -> None:
    ...


@decorator
def bar(c: int, d: str) -> None:
    ...


foo(1, b="2")
bar(c=1, d="2")

foo(1, "2")  # type: ignore[misc]
foo(a=1, e="2")  # type: ignore[call-arg]
decorator(1)  # type: ignore[type-var]
