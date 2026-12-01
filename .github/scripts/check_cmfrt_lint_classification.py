"""Check that custom/cmfrt-lint-classification.txt classifies every CMFRT custom article exactly once.

Each custom/knowledge/**/cmfrt-*.md article needs one line "<slug> <class>", where class is LINTED,
COMPILER or REVIEWER. The cmfrt-lint selftest in PlaybookConfig reads the same file, so a new article
that is missing here fails this pull request instead of the nightly PlaybookConfig run.

    python .github/scripts/check_cmfrt_lint_classification.py --root .
    python .github/scripts/check_cmfrt_lint_classification.py --self-test
"""
import argparse
import sys
from pathlib import Path

CLASSES = {"LINTED", "COMPILER", "REVIEWER"}
LIST_PATH = "custom/cmfrt-lint-classification.txt"


def check(article_slugs, list_text):
    """Return the problems as a list of strings. An empty list means the file is correct."""
    problems = []
    seen = {}
    for number, raw in enumerate(list_text.splitlines(), start=1):
        line = raw.strip()
        if not line or line.startswith("#"):
            continue
        parts = line.split()
        if len(parts) != 2 or parts[1] not in CLASSES:
            problems.append(f"{LIST_PATH}:{number}: expected '<slug> LINTED|COMPILER|REVIEWER', got '{line}'")
            continue
        slug = parts[0]
        if slug in seen:
            problems.append(f"{LIST_PATH}:{number}: {slug} is listed again (first on line {seen[slug]})")
            continue
        seen[slug] = number
        if slug not in article_slugs:
            problems.append(f"{LIST_PATH}:{number}: {slug} has no article custom/knowledge/**/{slug}.md")
    for slug in sorted(article_slugs - seen.keys()):
        problems.append(f"{slug}: not classified. Add '{slug} LINTED|COMPILER|REVIEWER' to {LIST_PATH}")
    return problems


def self_test():
    articles = {"cmfrt-a", "cmfrt-b"}
    assert check(articles, "# header\ncmfrt-a LINTED\ncmfrt-b REVIEWER\n") == []
    assert any("cmfrt-b: not classified" in p for p in check(articles, "cmfrt-a LINTED\n"))
    assert any("listed again" in p for p in check(articles, "cmfrt-a LINTED\ncmfrt-a REVIEWER\ncmfrt-b COMPILER\n"))
    assert any("has no article" in p for p in check(articles, "cmfrt-a LINTED\ncmfrt-b LINTED\ncmfrt-x REVIEWER\n"))
    assert any("expected" in p for p in check(articles, "cmfrt-a LINTED\ncmfrt-b OTHER\n"))
    print("check_cmfrt_lint_classification self-test: PASS")


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--root", default=".")
    parser.add_argument("--self-test", action="store_true")
    args = parser.parse_args()
    if args.self_test:
        self_test()
        return 0
    root = Path(args.root)
    articles = {p.stem for p in (root / "custom/knowledge").rglob("cmfrt-*.md")}
    list_file = root / LIST_PATH
    if not list_file.is_file():
        print(f"{LIST_PATH} is missing")
        return 1
    problems = check(articles, list_file.read_text(encoding="utf-8"))
    for problem in problems:
        print(problem)
    if problems:
        return 1
    print(f"cmfrt-lint classification: PASS, {len(articles)} custom articles, each classified once")
    return 0


if __name__ == "__main__":
    sys.exit(main())
