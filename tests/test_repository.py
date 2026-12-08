from pathlib import Path
import csv
import json


ROOT = Path(__file__).resolve().parent.parent


def test_paper_structure_files_exist():
    assert (ROOT / "paper" / "main.tex").is_file()
    assert (ROOT / "paper" / "references.bib").is_file()
    assert (ROOT / "slides" / "slides.md").is_file()
    assert (ROOT / "docs" / "index.md").is_file()
    assert (ROOT / "zensical.toml").is_file()
    assert (ROOT / "Makefile").is_file()


def test_replication_suite_integrity():
    scenes_path = ROOT / "src" / "configs" / "scenes.json"
    assert scenes_path.is_file()
    data = json.loads(scenes_path.read_text(encoding="utf-8"))
    assert len(data["scenes"]) == 4

    ratings_path = ROOT / "src" / "data" / "focus_group_ratings.csv"
    assert ratings_path.is_file()
    with ratings_path.open(encoding="utf-8") as handle:
        rows = list(csv.DictReader(handle))
    assert len(rows) == 8
