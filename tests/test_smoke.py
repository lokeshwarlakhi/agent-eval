import agent_eval


def test_package_imports() -> None:
    assert agent_eval is not None


def bad(items=None):
    pass
