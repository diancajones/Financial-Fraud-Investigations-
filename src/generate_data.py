"""Generate reproducible fictional loan records. Python 3.10+, standard library only."""
import csv
import random
from pathlib import Path
from collections import Counter
from datetime import date, timedelta

SPEC = [["legitimate","none",5500],["fraud","identity",650],["fraud","income_employment",600],["fraud","documents",500],["fraud","duplicate",400],["fraud","bank_ownership",350],["pending","identity",500],["pending","income_employment",450],["pending","documents",400],["pending","credit_discrepancy",350],["pending","bank_ownership",300]]
def generate():
    rng = random.Random(2026)
    labels = [(status, category) for status, category, count in SPEC for _ in range(count)]
    rng.shuffle(labels)
    rows = []
    for i, (status, category) in enumerate(labels, 1):
        income = rng.randint(25000, 180000)
        debt = rng.randint(0, int(income / 12 * .55))
        checks = dict.fromkeys(["identity","income_employment","documents","duplicate","bank_ownership","credit_discrepancy"], "clear")
        if status != "legitimate":
            checks[category] = "unresolved" if status == "pending" else rng.choice(["unresolved","discrepancy"])
        if rng.random() < .08:
            key = rng.choice(list(checks))
            if checks[key] == "clear":
                checks[key] = "unresolved"
        rows.append(dict(application_id=f"APP-{i:05}", application_date=(date(2026,1,1)+timedelta(days=rng.randrange(365))).isoformat(), loan_amount=rng.randrange(2000,40001,500), annual_income=income, monthly_debt=debt, credit_score=rng.randint(550,820), **checks, reference_outcome=status, scenario_category=category))
    assert len(rows) == len({r["application_id"] for r in rows}) == 10000
    assert Counter((r["reference_outcome"],r["scenario_category"]) for r in rows) == Counter({(s,c):n for s,c,n in SPEC})
    path = Path(__file__).resolve().parents[1] / "data" / "loan_applications.csv"
    path.parent.mkdir(exist_ok=True)
    with path.open("w", newline="", encoding="utf-8") as f:
        writer = csv.DictWriter(f, fieldnames=list(rows[0]))
        writer.writeheader()
        writer.writerows(rows)
    print(Counter(r["reference_outcome"] for r in rows))
    print(path)
if __name__ == "__main__":
    generate()
