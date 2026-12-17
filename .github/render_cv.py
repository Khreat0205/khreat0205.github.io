"""Adapt the website CV to RenderCV without editing the Jekyll data."""
from pathlib import Path

import yaml

data = yaml.safe_load(Path("_data/cv.yml").read_text(encoding="utf-8"))
cv = data["cv"]
cv["headline"] = cv.pop("label")
if image := cv.pop("image", None):
    cv["photo"] = image
sections = {"Professional Summary": [cv.pop("summary")], **cv["sections"]}
cv["sections"] = sections
for entry in sections["Education"]:
    entry["degree"] = entry.pop("studyType")
    if entry.get("end_date") == "Present":
        entry["end_date"] = "present"
for award in sections["Awards"]:
    award["name"] = f"{award.pop('title')} ({award.pop('awarder')})"
for section, field in (("Skills", "keywords"), ("References", "reference")):
    sections[section] = [
        {"label": item["name"], "details": item[field]} for item in sections[section]
    ]

Path("_data/rendercv.yaml").write_text(
    yaml.safe_dump(data, allow_unicode=True, sort_keys=False), encoding="utf-8"
)
