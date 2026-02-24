# 🎓 CRM Student Risk Intelligence System

Transform structured CRM data into predictive student retention intelligence using SQL, Machine Learning, and Power BI.

---

### Status: Active  
### Stack: Python | MySQL | Scikit-learn | Power BI | SQL | DAX  

---

## 📄 Project Overview

This project demonstrates a complete end-to-end predictive analytics system, converting structured CRM tables into an AI-driven student risk intelligence framework.

The system integrates:

- 📊 Analytics-ready SQL feature engineering layer  
- 🌲 Random Forest predictive modeling engine  
- 📈 Risk scoring mechanism (0–100 scale)  
- 📋 Executive Power BI dashboard for retention strategy  
- 🔄 Database → Model → Database → BI architecture  
 
Domain: EdTech | CRM Analytics | Predictive Retention

---

## 🎯 Business Objective

Enable early identification of at-risk students by:

- Detecting behavioral disengagement
- Quantifying dropout probability
- Segmenting students into risk categories
- Supporting proactive intervention strategies

This shifts the platform from reactive reporting to predictive intelligence.

---

## 🏗 System Architecture

### 1️⃣ Data Engineering Layer (MySQL)

- Normalized relational schema
- Foreign key enforcement
- `student_analytics` SQL view
- Derived features:
  - Engagement Score (weighted metric)
  - Academic Score (composite performance indicator)
  - Enrollment Tenure (days since enrollment)

This layer transforms fragmented CRM tables into a modeling-ready dataset.

---

### 2️⃣ Predictive Intelligence Layer (Machine Learning)

- Stratified train-test split
- Random Forest (class-balanced)
- ROC-AUC evaluation
- Recall-focused performance optimization
- Feature importance analysis

Generated Outputs:

- `dropout_probability`
- `risk_score` (0–100)
- `risk_category` (Low / Medium / High)

Predictions are written back into SQL for scalable deployment.

---

### 3️⃣ Decision Intelligence Layer (Power BI)

Executive Dashboard Includes:

- Total Students KPI
- High Risk %
- Average Risk Score
- Actual Dropout %
- Risk Segmentation Chart
- Engagement vs Academic Clustering
- Course-Level Risk Analysis
- Priority Student Intervention Table

This layer converts predictive outputs into actionable retention strategy.

---

## 📊 Model Performance

- ROC-AUC ≈ 0.74  
- Balanced Random Forest  
- Strong negative correlation between engagement/academic performance and dropout  
- Risk scoring calibrated for intervention prioritization  

---

## 🔍 Key Features

### 📌 Data Transformation Engine
SQL-based feature engineering and CRM consolidation.

### 📌 Predictive Risk Scoring
Continuous dropout probability converted into actionable risk categories.

### 📌 Production-Ready Architecture
Database → ML → Database → BI integration loop.

### 📌 Executive Visualization
Retention-focused dashboard for decision-makers.

---

## 💡 Business Impact

- Enables early intervention  
- Improves student retention monitoring  
- Bridges CRM data with AI-driven insights  
- Demonstrates scalable predictive analytics architecture  

---

## 🛠 Technology Stack

- Python
- MySQL
- Pandas
- Scikit-learn
- SQLAlchemy
- Power BI
- DAX

---

## 👩‍💻 Author

Manjiri Gajmal  
Data Scientist | Predictive Modeling | CRM Intelligence | NLP
