from pathlib import Path
import pandas as pd

ROOT=Path(__file__).resolve().parents[1]
df=pd.read_csv(ROOT/"data/raw/hr_employee_data.csv")
out=ROOT/"data/processed"; out.mkdir(parents=True,exist_ok=True)
df=df.drop_duplicates("employee_id")
df["attrition_flag"]=(df["attrition"]=="Yes").astype(int)
dept=df.groupby("department",as_index=False).agg(
    headcount=("employee_id","nunique"),
    leavers=("attrition_flag","sum"),
    avg_income=("monthly_income","mean"),
    avg_tenure=("years_at_company","mean"))
dept["attrition_rate"]=dept["leavers"]/dept["headcount"]
for col in ["overtime","job_satisfaction","work_life_balance","department","job_role"]:
    seg=df.groupby(col,as_index=False).agg(
        headcount=("employee_id","nunique"), leavers=("attrition_flag","sum"))
    seg["attrition_rate"]=seg["leavers"]/seg["headcount"]
    seg.to_csv(out/f"by_{col}.csv",index=False)
df.to_csv(out/"employees_clean.csv",index=False)
dept.to_csv(out/"department_summary.csv",index=False)
print("Headcount:",df.employee_id.nunique())
print("Leavers:",int(df.attrition_flag.sum()))
print("Attrition rate:",round(df.attrition_flag.mean()*100,2),"%")
print("Processed outputs:",out)
