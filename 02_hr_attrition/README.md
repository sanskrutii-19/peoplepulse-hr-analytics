# PeoplePulse | HR Attrition & Workforce Analytics

**Portfolio project · Python · SQL · Power BI**

## Business question
HR wants to understand workforce composition and explore which employee attributes are associated with attrition.

## Files
- `data/raw/hr_employee_data.csv` — synthetic employee-level practice data.
- `python/analyze.py` — data validation and grouped analysis.
- `sql/analysis.sql` — SQL queries for attrition rates and segment comparisons.
- `powerbi/measures.dax` — DAX measures.
- `reports/analysis_template.md` — evidence-based reporting template.

## Run
```bash
python -m pip install -r requirements.txt
python python/analyze.py
```

## Dashboard pages
1. Workforce Overview — headcount, attrition count, attrition rate, average tenure.
2. Attrition Drivers — overtime, satisfaction, work-life balance.
3. Department & Role — attrition rate by department and role.
4. Employee Profile — age, tenure and income distributions.

## Important interpretation warning
This dataset is synthetic. The generated attrition labels are illustrative and intentionally associated with a few variables for analysis practice. Correlation does not prove causation; do not claim that overtime or satisfaction *causes* attrition.
