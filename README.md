An end-to-end data analytics project on a telecommunications customer churn dataset (5,635 customers, 21 features), combining SQL business analysis, Python-based machine learning, and business insight generation to predict churn and quantify its revenue impact.


What's Inside

-SQL Analysis — Database design, CSV ingestion via BULK INSERT, and business queries covering churn KPIs, revenue-at-risk, churn by contract/payment/internet service, and tenure lifecycle segmentation.

-Data Cleaning & Preprocessing — Handled redundant service indicators, standardized categorical variables, and imputed 493 missing TotalCharges values using a CatBoostRegressor model (preserving relationships with tenure and service attributes rather than naive mean/median filling).

-Exploratory Data Analysis — Churn patterns across tenure, contract type, payment method, internet service, and monthly charges.

-Machine Learning — Trained and compared Logistic Regression, Random Forest, and Gradient Boosting classifiers; evaluated with Accuracy, Precision, Recall, F1-Score, ROC-AUC, and cross-validation.

-Business Insights — Quantified revenue lost to churn and identified high-risk customer segments to support retention strategy.
