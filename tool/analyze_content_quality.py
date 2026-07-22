# -*- coding: utf-8 -*-
"""Analyze SotongCar content quality (length, structure signals)."""
from pathlib import Path
import re
import json

ROOT = Path(__file__).resolve().parents[1]


def extract_articles(path: Path):
    text = path.read_text(encoding="utf-8")
    parts = re.split(r"KnowledgeArticle\(", text)[1:]
    rows = []
    for p in parts:
        mid = re.search(r"id:\s*'([^']+)'", p)
        mt = re.search(r"title:\s*'([^']+)'", p)
        mb = re.search(r"body:\s*'((?:\\'|[^'])*)'", p, re.S)
        if not mb:
            mb = re.search(r'body:\s*"((?:\\"|[^"])*)"', p, re.S)
        body = mb.group(1) if mb else ""
        body = body.replace("\\n", "\n").replace("\\'", "'")
        desc_m = re.search(r"description:\s*'((?:\\'|[^'])*)'", p, re.S)
        desc = desc_m.group(1) if desc_m else ""
        safety = "safetyNotes:" in p
        rows.append(
            {
                "id": mid.group(1) if mid else "?",
                "title": mt.group(1) if mt else "?",
                "body_len": len(body),
                "desc_len": len(desc),
                "has_safety": safety,
                "has_principle": any(
                    k in body for k in ("원리", "작동", "구성", "진단", "원인")
                ),
                "template_like": body.strip().startswith(desc.strip()[:40])
                if desc
                else False,
            }
        )
    return rows


def grade(row):
    # Content quality, not length alone
    score = 0
    if row["body_len"] >= 1800:
        score += 2
    elif row["body_len"] >= 800:
        score += 1
    if row["has_principle"]:
        score += 1
    if row["has_safety"]:
        score += 1
    if row["template_like"] and row["body_len"] < 600:
        score -= 1
    if row["body_len"] < 350:
        return "D"
    if score >= 4 and row["body_len"] >= 1800:
        return "A"
    if score >= 3 and row["body_len"] >= 800:
        return "B"
    if row["body_len"] < 500:
        return "D"
    return "C"


def main():
    vehicle = extract_articles(ROOT / "lib/data/vehicle/vehicle_articles.dart")
    farm = extract_articles(ROOT / "lib/data/farm_machine/farm_articles.dart")
    for r in vehicle + farm:
        r["grade"] = grade(r)
    out = {
        "vehicle": vehicle,
        "farm": farm,
        "vehicle_grade_counts": {},
        "farm_grade_counts": {},
    }
    for g in "ABCD":
        out["vehicle_grade_counts"][g] = sum(1 for r in vehicle if r["grade"] == g)
        out["farm_grade_counts"][g] = sum(1 for r in farm if r["grade"] == g)
    (ROOT / "tool" / "_quality_snapshot.json").write_text(
        json.dumps(out, ensure_ascii=False, indent=2), encoding="utf-8"
    )
    print("vehicle", out["vehicle_grade_counts"])
    print("farm", out["farm_grade_counts"])
    for r in vehicle:
        print(r["id"], r["grade"], r["body_len"], r["title"])


if __name__ == "__main__":
    main()
