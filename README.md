# IBM Telco Customer Churn Analysis

An end-to-end customer churn project on the IBM Telco dataset, built with **SQL (MySQL)**, **Python** and **Power BI**. The project finds out why telecom customers leave, tests which factors matter statistically, predicts who is most likely to churn, and presents the results in an interactive dashboard.

> **Headline result:** 1,869 of 7,043 customers churned (**26.54%**, about 1 in 4). The highest-risk segment is **fiber optic customers on month-to-month contracts, with 54.61% churn**.

---

## Table of Contents

- [Business Problem](#business-problem)
- [Dataset](#dataset)
- [Tools and Technologies](#tools-and-technologies)
- [Project Workflow](#project-workflow)
- [Key Findings](#key-findings)
- [Statistical Testing](#statistical-testing)
- [Machine Learning Results](#machine-learning-results)
- [Power BI Dashboard](#power-bi-dashboard)
- [Business Recommendations](#business-recommendations)
- [Repository Structure](#repository-structure)
- [How to Run](#how-to-run)
- [Limitations and Next Steps](#limitations-and-next-steps)
- [Author](#author)

---

## Business Problem

Customer churn is expensive: losing a customer means losing recurring revenue, and winning a new one costs more than keeping an existing one. This project answers:

1. How many customers churn, and what does it cost?
2. Which customer groups, services, contracts and payment methods are linked to higher churn?
3. Are those differences statistically significant, or just noise?
4. Can churn be predicted, and how well?
5. What should the business do to retain at-risk customers?

---

## Dataset

**IBM Telco Customer Churn**: 7,043 customers and 21 columns. The target variable is `Churn`.

| Group | Columns |
|---|---|
| Customer profile | CustomerID, Gender, SeniorCitizen, Partner, Dependents |
| Services | PhoneService, MultipleLines, InternetService, OnlineSecurity, OnlineBackup, DeviceProtection, TechSupport, StreamingTV, StreamingMovies |
| Contract and billing | Contract, PaperlessBilling, PaymentMethod, MonthlyCharges, TotalCharges |
| Tenure and outcome | Tenure, Churn |

**Data quality:** no missing values, no duplicate rows or CustomerIDs, and no outliers under the IQR rule in the numeric columns.

| Churn | Customers | Share |
|---|---:|---:|
| Retained | 5,174 | 73.46% |
| Churned | 1,869 | 26.54% |

---

## Tools and Technologies

| Area | Tools |
|---|---|
| Database | MySQL, MySQL Workbench |
| Programming | Python (pandas, NumPy, Matplotlib, Seaborn, SciPy, scikit-learn, XGBoost), Jupyter Notebook |
| Visualization | Power BI Desktop |

---

## Project Workflow

### 1. SQL analysis (MySQL)

70+ queries covering:

- **Data validation:** record count, NULL checks, duplicate CustomerIDs, distinct values of every categorical column, fixing a BOM character in the `CustomerID` column name
- **Churn by demographics, services, contract, payment method and billing**
- **Charges and tenure:** averages by churn status, tenure groups and monthly-charge groups using `CASE`
- **Combined analysis:** contract x internet service x payment method
- **Advanced SQL:** `HAVING`, subqueries, `RANK()`, `OVER()` and `PARTITION BY` window functions
- **Business questions:** highest-churn group, highest-churn contract, services linked to churn, effect of tenure and charges, retention priorities

### 2. Python: EDA and statistical analysis

- Data checks (shape, types, nulls, duplicates, IQR outlier check)
- Univariate, bivariate and tri-variate analysis
- Correlation analysis (Pearson and Spearman)
- Churn analysis by every feature
- Statistical tests: Chi-square, Cramér's V, Mann-Whitney U (with Shapiro-Wilk and Levene checks for assumptions)

### 3. Python: machine learning

- 19 features, target encoded as 0 = retained, 1 = churned
- Stratified 90/10 train-test split (6,338 train / 705 test rows, `random_state=42`)
- One shared pipeline: `StandardScaler` for numeric columns and `OneHotEncoder` for categorical columns
- Seven classifiers compared on accuracy, precision, recall, F1 and ROC-AUC
- Decision-threshold tuning on XGBoost

### 4. Power BI dashboard

A 3-page interactive dashboard with KPI cards and slicers (see [Power BI Dashboard](#power-bi-dashboard)).
## Dashboard Preview

### Dashboard 1
![Dashboard 1](powerbi/PBi1.png)

### Dashboard 2
![Dashboard 2](powerbi/PBi2.png)

### Dashboard 3
![Dashboard 3](powerbi/PBi3.png)
---

## Key Findings

| Factor | Finding |
|---|---|
| Overall | 26.54% of customers churned |
| Contract | Month-to-month **42.71%**, one year 11.27%, two year 2.83% |
| Internet service | Fiber optic **41.89%**, DSL 18.96%, no internet 7.41% |
| Payment method | Electronic check **45.29%**, mailed check 19.11%, bank transfer 16.71%, credit card 15.24% |
| Paperless billing | Yes 33.57%, No 16.33% |
| Tenure | 0-12 months **47.44%**, 13-24 months 28.71%, 25-48 months 20.39%, 49-72 months 9.51% |
| Monthly charges | Up to 35: 10.89%, 35-70: 23.94%, over 70: **35.36%** |
| Services | Without online security 41.77% vs 14.61% with; without tech support 41.64% vs 15.17% with |
| Demographics | Senior citizens 41.68% vs 23.61%; no partner 32.96% vs 19.66%; no dependents 31.28% vs 15.45%; gender has no real effect (26.92% vs 26.16%) |
| Churned vs retained | Average tenure 17.98 vs 37.57 months; average monthly charges 74.44 vs 61.27 |
| **Highest-risk segment** | **Fiber optic + month-to-month: 54.61% churn** |

Ranking of internet service and contract combinations (SQL `RANK()`):

| Rank | Internet service | Contract | Churn rate |
|---:|---|---|---:|
| 1 | Fiber optic | Month-to-month | 54.61% |
| 2 | DSL | Month-to-month | 32.22% |
| 3 | Fiber optic | One year | 19.29% |
| 4 | No internet | Month-to-month | 18.89% |
| 5 | DSL | One year | 9.30% |
| 6 | Fiber optic | Two year | 7.23% |
| 7 | No internet | One year | 2.47% |
| 8 | DSL | Two year | 1.91% |
| 9 | No internet | Two year | 0.78% |

Of the 1,869 churned customers, **1,655 (88.5%) were on month-to-month contracts** and **1,297 (about 69%) used fiber optic**.

---

## Statistical Testing

**Chi-square and Cramér's V (16 categorical features vs churn):** 14 of 16 features are significantly associated with churn (p < 0.05). **Gender** (p = 0.4866) and **PhoneService** (p = 0.3388) are not.

Strongest associations (Cramér's V):

| Feature | Cramér's V |
|---|---:|
| Contract | 0.410 |
| OnlineSecurity | 0.347 |
| TechSupport | 0.343 |
| InternetService | 0.323 |
| PaymentMethod | 0.303 |

**Mann-Whitney U (numeric features vs churn):** Shapiro-Wilk showed the data is not normally distributed and Levene's test showed unequal variances, so a non-parametric test was used. All three differences are significant.

| Feature | Churned median | Retained median |
|---|---:|---:|
| Tenure (months) | 10 | 38 |
| MonthlyCharges | 79.65 | 64.43 |
| TotalCharges | 703.55 | 1,679.53 |

**Correlation:** Tenure and TotalCharges are strongly correlated (Pearson r = 0.83, Spearman 0.89). MonthlyCharges and TotalCharges: r = 0.65. Tenure and MonthlyCharges: r = 0.25.

---

## Machine Learning Results

Performance on the 705 held-out test customers (threshold 0.5):

| Model | Accuracy | Precision | Recall | F1 | ROC-AUC |
|---|---:|---:|---:|---:|---:|
| Logistic Regression | 0.8128 | 0.6897 | 0.5348 | **0.6024** | **0.8529** |
| Decision Tree | 0.7348 | 0.5000 | 0.5027 | 0.5013 | 0.6623 |
| Random Forest | 0.7872 | 0.6370 | 0.4599 | 0.5342 | 0.8255 |
| KNN | 0.7645 | 0.5574 | 0.5455 | 0.5514 | 0.7958 |
| SVM | 0.7929 | 0.6589 | 0.4545 | 0.5380 | 0.7937 |
| Gaussian Naive Bayes | 0.6965 | 0.4595 | **0.8182** | 0.5885 | 0.8154 |
| **XGBoost** | **0.8170** | **0.7197** | 0.5080 | 0.5956 | **0.8529** |

**XGBoost** has the best accuracy and precision and ties Logistic Regression on ROC-AUC. Gaussian Naive Bayes catches the most churners but has the lowest accuracy and precision.

**XGBoost confusion matrix at threshold 0.5:** 481 retained customers correctly kept, 37 false alarms, 92 churners missed, 95 churners caught.

Because missing a churner is usually costlier than a wasted retention offer, the decision threshold was tuned:

| Threshold | Churners caught (of 187) | False alarms | Precision | Recall | F1 | Accuracy |
|---:|---:|---:|---:|---:|---:|---:|
| 0.5 | 95 | 37 | 0.72 | 0.51 | 0.60 | 0.82 |
| 0.4 | 117 | 72 | 0.62 | 0.63 | 0.62 | 0.80 |
| **0.3** | **140** | 117 | 0.54 | 0.75 | **0.63** | 0.77 |
| 0.1 | 176 | 249 | 0.41 | 0.94 | 0.58 | 0.63 |

Lowering the threshold to 0.3 raises recall from 51% to 75% and gives the best F1, at the cost of more false alarms.

---

## Power BI Dashboard

An interactive 3-page dashboard. The PDF export is in [`powerbi/`](powerbi/).

**Page 1: Customer Churn Analysis.** KPI cards (total customers, churned customers, churn rate 26.54%, retained customers, retention rate 73.46%), churn distribution, and churn by contract, dependents, tenure group, partner, senior citizen status, payment method and monthly-charge bins. Slicers: internet service, contract, gender.

![Customer Churn Analysis](images/dashboard_1_overview.png)

**Page 2: Service-Based Churn Analysis.** Churn by internet service, multiple lines, phone service, device protection, online backup and online security. Slicers: gender, churn.

![Service-Based Churn Analysis](images/dashboard_2_services.png)

**Page 3: Charges and Financial Analysis.** Average tenure (32.37), average monthly charges (64.76), average total charges (2.28K) and total revenue at risk (139.13K, which matches the combined monthly charges of the 1,869 churned customers). Average monthly and total charges by churn, contract and tenure group.

![Charges and Financial Analysis](images/dashboard_3_charges.png)

---

## Business Recommendations

1. **Focus on new customers:** onboarding and early engagement during the first 12 months, when churn is highest (47.44%).
2. **Encourage long-term contracts:** offer discounts and benefits to move customers off month-to-month plans.
3. **Review fiber optic services:** investigate pricing, service quality and satisfaction.
4. **Promote add-on services:** online security, online backup, device protection and tech support go with much lower churn.
5. **Review the payment experience:** encourage automatic payments and study why electronic check users churn at 45.29%.
6. **Monitor high-charge customers:** review pricing and provide suitable offers.
7. **Prioritize high-risk segments:** use the model's churn probabilities to target retention support, starting with month-to-month fiber optic customers.

---

## Repository Structure

```
IBM-Telco-Customer-Churn-Analysis/
├── README.md
├── data/
│   └── data_CSV.csv                         # IBM Telco Customer Churn dataset
├── sql/
│   └── churn_analysis.sql                   # all MySQL queries
├── python/
│   ├── Telecom_Customer_Churn_EDA.ipynb     # EDA and statistical analysis
│   └── ML_Analysis.ipynb                    # machine learning models
├── powerbi/
│   ├── Customer_Churn_Dashboard.pbix        # Power BI file
│   └── C_Churn.pdf                          # dashboard PDF export
├── images/
│   ├── dashboard_1_overview.png
│   ├── dashboard_2_services.png
│   └── dashboard_3_charges.png
└── reports/
    ├── SQL_Analysis_Report.pdf
    └── Python_Analysis_Report.pdf
```

Rename the files above to match the names you actually use.

---

## How to Run

### SQL

1. Create a MySQL database and import `data/data_CSV.csv` into a table named `churndata`.
2. If the first column is imported as `ï»¿CustomerID`, rename it (this is included in the script):
   ```sql
   ALTER TABLE churndata RENAME COLUMN `ï»¿CustomerID` TO CustomerID;
   ```
3. Run `sql/churn_analysis.sql` in MySQL Workbench.

### Python

```bash
pip install pandas numpy matplotlib seaborn scipy scikit-learn xgboost jupyter
jupyter notebook
```

Open the notebooks in `python/`. The notebooks read the CSV from a local path, so **change the `pd.read_csv(...)` path** to `data/data_CSV.csv` before running.

### Power BI

Open `powerbi/Customer_Churn_Dashboard.pbix` in Power BI Desktop. If it asks for the data source, point it to `data/data_CSV.csv`.

---

## Limitations and Next Steps

- Models were evaluated on a single stratified train-test split. Adding cross-validation would give more stable estimates.
- The models use default or lightly set parameters. Hyperparameter tuning (for example with `GridSearchCV`) could improve results.
- The target is imbalanced (about 27% churn). Class weights or resampling are worth testing.
- Feature importance or SHAP values would show which features drive each prediction.
- The dataset is a snapshot, so the findings show association, not proof that a change in contract or service would reduce churn.

---

## Author

**Prajakta Sanjay Kadam**: M.Sc. Statistics | Data Analyst

- LinkedIn: [linkedin.com/in/prajaktakadam1438](https://linkedin.com/in/prajaktakadam1438)
- GitHub: [github.com/DataWithPrajakta](https://github.com/DataWithPrajakta)

If you found this project useful, please star the repository.
