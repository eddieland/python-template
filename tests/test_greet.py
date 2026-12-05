import pytest

from python_template import greet


def test_greets_by_name() -> None:
    assert greet("Ada") == "Hello, Ada."


def test_ignores_surrounding_whitespace() -> None:
    assert greet("  Ada \n") == "Hello, Ada."


@pytest.mark.parametrize("name", ["", "   "])
def test_refuses_an_empty_name(name: str) -> None:
    with pytest.raises(ValueError, match="a name is required"):
        greet(name)
