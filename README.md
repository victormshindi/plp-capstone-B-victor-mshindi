# Mobile Money Transaction Risk & Monitoring: A PaySim Analytics Study

**Author:** Victor Mshindi
**Track:** B — Fintech and Mobile Money

## 1. Project Overview

This project analyses PaySim synthetic financial transactions to identify patterns associated with fraud-labelled transactions.

**Business question:** How should management prioritise transaction-monitoring resources to identify risky patterns while monitoring normal customer activity?

Primary stakeholder: Head of Fraud and Transaction Monitoring.

## 2. Key Findings

- Dataset: 6,362,620 transactions and 8,213 fraud-labelled transactions.
- Overall fraud-label rate: approximately 0.1291%.
- TRANSFER fraud-label rate: approximately 0.7688%.
- CASH_OUT fraud-label rate: approximately 0.1840%.
- TRANSFER and CASH_OUT account for all fraud-labelled transactions.
- Transactions above 1 million represent approximately 2.05% of transaction volume and 32.94% of fraud-labelled transactions.
- The existing flag field has approximately 0.19% recall.
- Mann–Whitney U test: p < 0.001 for the sampled transaction-amount comparison.

These findings describe the synthetic dataset and are not confirmed real-world fraud patterns.

## 3. Recommendations

1. Prioritise monitoring of TRANSFER and CASH_OUT transactions.
2. Combine amount bands with transaction type and behavioural context.
3. Review existing flagging rules because their observed recall is very low.
4. Investigate unusual time patterns while considering transaction volumes.
5. Validate proposed rules against appropriately governed real operational data.

## 4. Dataset

**Name:** Synthetic Financial Datasets for Fraud Detection (PaySim)

**Source:** https://www.kaggle.com/datasets/ealaxi/paysim1

**Accessed:** 7 December 2026

**Licence:** CC BY-SA 4.0; confirm the current licence on the dataset page.

The dataset is synthetic. The raw dataset is not included because of its size. See `data/README.md` for acquisition instructions, field descriptions and privacy considerations.

## 5. Tools

- Python, pandas and NumPy
- Matplotlib and Seaborn
- SciPy
- SQLite and SQL
- Jupyter / Google Colab
- openpyxl and ReportLab

## 6. Repository Structure

```text
.
├── data/README.md
├── notebooks/
│   ├── 01_cleaning.ipynb
│   ├── 02_eda.ipynb
│   └── 03_analysis.ipynb
├── reports/
│   ├── executive_summary.pdf
│   ├── stakeholder_summary.xlsx
│   ├── dashboard.png
│   ├── visual_report.pdf
│   └── slides.pdf
├── sql/queries.sql
├── src/cleaning.py
├── requirements.txt
└── README.md
```

## 7. Reproducing the Analysis

1. Clone this repository.
2. Install dependencies using `pip install -r requirements.txt`.
3. Download PaySim from the source above.
4. Follow the instructions in `data/README.md`.
5. Run the notebooks in order: cleaning, EDA, then analysis.

The SQLite database is generated during the cleaning workflow and is not committed to this repository.

## 8. Reports, Dashboard and Presentation

### Interactive Dashboard
[View the Live Looker Studio Dashboard](https://datastudio.google.com/reporting/a0e8bac1-444a-47b9-ada0-a8333ab9d74b)

![Mobile Money Transaction Risk Dashboard](reports/dashboard.png)

### Project Reports
- [Executive Summary](reports/executive_summary.pdf)
- [Visual Report](reports/visual_report.pdf)
- [Dashboard Screenshot](reports/dashboard.png)
- [Stakeholder Workbook](reports/stakeholder_summary.xlsx)
- [Presentation Slides](reports/slides.pdf)

### Project Presentation
The project presentation video will be added here.

## 9. Limitations and Responsible Use

- PaySim is synthetic data and cannot establish real-world fraud rates.
- Simulation steps are not calendar timestamps.
- Statistical significance does not establish causation.
- The non-fraud statistical comparison uses a systematic sample, not a random sample.
- Pseudonymisation reduces direct identifier exposure but does not eliminate all privacy risks.
- No automated fraud decision should be deployed based on this project alone.

## 10. Author

**Victor Mshindi**

Kenya


## Project Presentation Video

[Watch the Capstone Presentation](https://www.loom.com/share/c7dfb03560ff4a68a5e14ad9fb12a29b)
