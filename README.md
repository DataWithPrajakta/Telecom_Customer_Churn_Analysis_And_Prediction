# Telco Customer Churn Prediction | Python, Machine Learning

Predicting which telecom customers are likely to leave (churn) using the **IBM Telco Customer Churn** dataset, with exploratory data analysis and machine learning models in Python.

> 🚧 **Status: Work in progress.** Analysis and modeling are being completed. This README will be updated with final results.

---

## 📌 1. Project Overview

- **Goal:** Identify the factors that cause customers to leave and build a model that predicts churn.
- **Business value:** Helps a telecom company find at-risk customers early and plan retention offers.
- **Type:** Binary classification (Churn: Yes / No)

---

## 📂 2. Dataset

- **Source:** IBM Telco Customer Churn dataset
- **Size:** 7,043 customers and 21 columns
- **Target column:** `Churn` (Yes / No)

**Main fields**

| Group | Columns |
|-------|---------|
| **Customer info** | gender, SeniorCitizen, Partner, Dependents |
| **Services** | PhoneService, MultipleLines, InternetService, OnlineSecurity, OnlineBackup, DeviceProtection, TechSupport, StreamingTV, StreamingMovies |
| **Account** | tenure, Contract, PaperlessBilling, PaymentMethod |
| **Charges** | MonthlyCharges, TotalCharges |
| **Target** | Churn |

---

## 🛠️ 3. Tools and Libraries

- **Language:** Python
- **Libraries:** Pandas, NumPy, Matplotlib, Seaborn, Scikit-learn
- **Environment:** Jupyter Notebook

---

## 🔄 4. Project Workflow

1. **Data understanding:** checked structure, data types and class balance
2. **Data cleaning:** handled missing values (for example in `TotalCharges`), fixed data types
3. **Exploratory Data Analysis (EDA):** churn by contract type, tenure, charges, services and payment method
4. **Feature engineering:** encoded categorical variables and scaled numeric features
5. **Model building:** trained and compared classification models
6. **Evaluation:** accuracy, precision, recall, F1-score, confusion matrix and ROC-AUC
7. **Insights and recommendations**

---

## 🤖 5. Models

| Model | Status |
|-------|--------|
| Logistic Regression | ⏳ In progress |
| K-Nearest Neighbors (KNN) | ⏳ In progress |
| Decision Tree | ⏳ In progress |
| Random Forest | ⏳ In progress |
| Boosting (AdaBoost / Gradient Boosting) | ⏳ In progress |

*Change the status to ✅ Done as you finish each model.*

---

## 📊 6. Results

*Coming soon.*

| Model | Accuracy | Precision | Recall | F1-score | ROC-AUC |
|-------|----------|-----------|--------|----------|---------|
| Logistic Regression | - | - | - | - | - |
| Random Forest | - | - | - | - | - |

---

## 💡 7. Key Insights

*Will be added after analysis is complete.*

---

## 📁 8. Folder Structure

```
├── README.md
├── data/          IBM Telco dataset (.csv)
├── notebooks/     Jupyter notebook (.ipynb)
├── images/        charts and result screenshots
└── report/        project report (.pdf), optional
```

---

## ▶️ 9. How to Run

1. Download or clone this repository.
2. Install the libraries: `pip install pandas numpy matplotlib seaborn scikit-learn jupyter`
3. Open the notebook in `notebooks/` with Jupyter Notebook.
4. Run all cells from top to bottom.

---

## 🔮 10. Next Steps

- [ ] Finish EDA and visualizations
- [ ] Train and compare all models
- [ ] Tune hyperparameters
- [ ] Handle class imbalance
- [ ] Identify top features driving churn
- [ ] Add final insights and recommendations

---

## 👩‍💻 11. Author

**Prajakta Sanjay Kadam**
M.Sc. Statistics, Shivaji University, Kolhapur

[![LinkedIn](https://img.shields.io/badge/LinkedIn-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/prajaktakadam1438)
