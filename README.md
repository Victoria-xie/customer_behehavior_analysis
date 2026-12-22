# 🛍️ Customer Shopping Behavior Analysis

**From raw data to business insights — with Python, MySQL & Tableau.**

An end-to-end data analytics project exploring customer shopping patterns, purchasing preferences, and sales performance based on 3,900 retail transaction records.

## 📊 Dashboard Preview

![Tableau Dashboard](images/tableau_dashboard.png)

*Interactive dashboard built with Tableau.*

## 🔄 Project Workflow

```mermaid
flowchart LR
    A[Raw CSV Data] --> B[Python & Pandas]
    B --> C[MySQL]
    C --> D[Business Analysis]
    D --> E[Tableau Dashboard]
    E --> F[Business Insights]
```

## 🛠️ Tech Stack

| Tool | Application |
|---|---|
| 🐍 Python / Pandas | Data cleaning, EDA & feature engineering |
| 🗄️ MySQL | SQL queries & business analysis |
| 📊 Tableau | Interactive dashboard |
| 💻 VS Code / Jupyter | Development environment |

## 🧹 What I Did

- **Data Cleaning:** Identified 37 missing review ratings and imputed them using category-level medians. Standardized column names and removed redundant features.
- **Feature Engineering:** Created age segments using `pd.qcut()` and converted purchase frequency into numerical day intervals.
- **SQL Analysis:** Answered 10 business questions covering customer segmentation, revenue, discounts, product ratings, shipping preferences, subscriptions, and loyalty.
- **Visualization:** Built a Tableau dashboard with KPI cards, interactive filters, category comparisons, and age-group analysis.
- **Reporting** 📝 *(mostly a brain-dump for the AI that turns it into slides — humans can read it too, but let's be real, nobody's grading attendance here).*: Documented the whole workflow and threw together a presentation, mostly so the AI has something to chew on when building the PPT.

## 🔧 My Implementation

This project is inspired by the work of **[Amlan Mohanty](https://github.com/amlanmohanty1)**. The original author provided the dataset, project framework, and learning resources.

My implementation follows the original analytical workflow while using a different toolchain:

- Replaced **Power BI with Tableau** for dashboard development.
- Used **VS Code + Jupyter Notebook** as the development environment.
- Prepared a Chinese analytical report and presentation.
- Explored data quality decisions, including category-based median imputation and redundant-column detection.

💡 One thing I learned: a dashboard can look impressive, but the more important question is whether the numbers actually mean something to the business.

For example, subscription customers do not necessarily spend more than non-subscribers in this dataset. This makes subscription conversion a more interesting business question than simply celebrating the number of subscribers.

## 📁 Project Files

- `customer_shopping_behavior.ipynb` — Python data preparation and EDA.
- `customer_behavior_sql_queries.sql` — SQL business analysis.
- `customer_behavior_dashboard.twb` — Tableau workbook.
- `customer_shopping_behavior.csv` — Dataset.
- `客户购物行为分析项目报告.md` — Project documentation.
- `客户购物行为分析项目报告.pptx` — Project presentation.

## 🙏 Acknowledgements & Learning Resources

Special thanks to **[Amlan Mohanty](https://github.com/amlanmohanty1)** for the original project, dataset, and educational resources.

- 📦 Original Repository: [Customer Trends Data Analysis](https://github.com/amlanmohanty1/customer-trends-data-analysis-SQL-Python-PowerBI)
- 🎥 Original Tutorial: [YouTube Project Walkthrough](https://www.youtube.com/watch?list=PLAx-M6Di0SisFJ1rv5M_FRHUlGA5rtUf_&v=5PrZvPeUw60)
- 📄 Dataset: `customer_shopping_behavior.csv` from the original repository.

This is an independent learning and implementation project. Credit for the original dataset, project framework, and learning materials belongs to the original author.

---

**Author:** [Victoria-xie](https://github.com/Victoria-xie)

<img width="1255" height="705" alt="image" src="https://github.com/user-attachments/assets/d8efeabc-eac5-435e-a049-4493961525f5" />
