import os
import re
from collections import Counter

README_TEMPLATE = """# 🐘 PostgreSQL / SQL Solutions

Structured PostgreSQL solutions across **LeetCode**, **DataLemur**, and **StrataScratch**, organized by core query patterns.

## 📊 Progress Dashboard
- **Total Problems Solved:** {total}
- **Topics Covered:** {topics_count}
- **By Platform:** {platform_summary}

## 📚 Problem Catalog

| # | Problem | Platform | Topic | Difficulty | Company | Solution | Date |
|---|---------|----------|-------|------------|---------|----------|------|
{rows}

---
*Auto-updated via [GitHub Actions](.github/workflows/update_readme.yml).*
"""

problems = []

for root, dirs, files in os.walk("."):
    if "/.git" in root or root.startswith("./.git") or "scripts" in root:
        continue

    for file in sorted(files):
        if file.endswith(".sql"):
            filepath = os.path.join(root, file).replace("\\", "/")
            with open(filepath, "r", encoding="utf-8", errors="ignore") as f:
                content = f.read()

            name = re.search(r"Problem Name\s*:\s*(.*)", content)
            platform = re.search(r"Platform\s*:\s*(.*)", content)
            topic = re.search(r"Topic\s*:\s*(.*)", content)
            diff = re.search(r"Difficulty\s*:\s*(.*)", content)
            company = re.search(r"Company Tag\s*:\s*(.*)", content)
            date = re.search(r"Date Solved\s*:\s*(.*)", content)

            problems.append({
                "name": name.group(1).strip() if name else file,
                "platform": platform.group(1).strip() if platform else "Other",
                "topic": topic.group(1).strip() if topic else "General",
                "diff": diff.group(1).strip() if diff else "-",
                "company": company.group(1).strip() if company else "-",
                "link": f"[{file}]({filepath})",
                "date": date.group(1).strip() if date else "-"
            })

platform_counts = Counter(p["platform"] for p in problems)
platform_summary = " | ".join(
    f"**{plat}:** {count}" for plat, count in sorted(platform_counts.items())
) if platform_counts else "None yet"

unique_topics = {p["topic"] for p in problems}
table_rows = [
    f"| {idx} | {p['name']} | `{p['platform']}` | `{p['topic']}` | {p['diff']} | {p['company']} | {p['link']} | {p['date']} |"
    for idx, p in enumerate(problems, 1)
]

with open("README.md", "w", encoding="utf-8") as f:
    f.write(README_TEMPLATE.format(
        total=len(problems),
        topics_count=len(unique_topics),
        platform_summary=platform_summary,
        rows="\n".join(table_rows) if table_rows else "| - | No problems added yet | - | - | - | - | - | - |"
    ))
