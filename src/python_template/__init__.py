"""python-template: replace this docstring with one line on what the package does."""

from typing import Final

__all__ = ["GREETING", "greet"]

#: What `greet` says before the name.
GREETING: Final = "Hello"


def greet(name: str) -> str:
    """Greet someone by name.

    Args:
        name: Who to greet. Surrounding whitespace is ignored.

    Returns:
        The greeting, ending in a period.

    Raises:
        ValueError: If the name is empty or only whitespace.
    """
    stripped = name.strip()
    if not stripped:
        raise ValueError("a name is required")
    return f"{GREETING}, {stripped}."
