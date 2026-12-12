# Climate Variability and Agricultural Productivity in Africa (2000–2022)

## Project Overview

This project investigates the relationship between climate variability and agricultural productivity across 54 African countries between 2000 and 2022.

It combines historical temperature and rainfall observations with FAOSTAT agricultural statistics to examine crop production, harvested area and yield patterns.

The project aims to provide insights that can support evidence-based agricultural planning, climate resilience and food-security decision-making.

## Business Problem

Agricultural productivity is influenced by several factors, including changing climate conditions. Understanding how temperature and rainfall patterns relate to crop productivity can help agricultural policymakers, agribusinesses and development partners make better-informed decisions.

## Key Analytical Questions

1. How have temperature and rainfall patterns changed between 2000 and 2022?
2. How have crop production, harvested area and yield changed over the same period?
3. What relationships exist between climate variables and crop yield?
4. How does agricultural productivity vary across countries and crops?
5. Which country-crop combinations show notable productivity trends?

## Key Findings

- The integrated dataset contains 50,505 records covering 54 countries and 142 crops.
- Average temperature increased from 24.23°C in 2000 to 24.56°C in 2022.
- Recorded crop production increased by approximately 103.8% between 2000 and 2022.
- Average crop yield increased by approximately 22.9%.
- Spearman correlation showed weak negative associations between yield and temperature (ρ = -0.076) and rainfall (ρ = -0.149).
- Productivity varied considerably across countries and crops.

## Tools and Technologies

- Python
- Pandas and NumPy
- Matplotlib and Seaborn
- SciPy
- SQL and SQLite
- Google Colab
- Looker Studio
- GitHub

## Repository Structure

```text
plp-capstone-c-nancy-kibunga/
│
├── data/
│   └── README.md
│
├── notebooks/
│   ├── 01_cleaning.ipynb
│   ├── 02_eda.ipynb
│   └── 03_analysis.ipynb
│
├── reports/
│   └── executive_summary.md
│
├── sql/
│   └── queries.sql
│
├── src/
│   └── cleaning.py
│
├── requirements.txt
└── README.md
```

## Dashboard

Interactive Looker Studio dashboard:

**(https://datastudio.google.com/reporting/a1adb58c-4875-46c3-9963-2a0be7b1698e)**

## How to Run the Project

1. Clone this repository.
2. Install the required libraries:

```bash
pip install -r requirements.txt
```

3. Open the notebooks using Google Colab or Jupyter Notebook.
4. Obtain the original datasets using the instructions in `data/README.md`.
5. Run the notebooks in the appropriate order.

## Limitations

- Some agricultural observations contain missing values.
- Only temperature and rainfall were examined as climate variables.
- Correlation does not establish causation.
- Other factors, including irrigation, soil quality and farming practices, were not included.
- Some FAOSTAT crop categories may overlap when calculating aggregate production and harvested area.

## Author

Nancy Kibunga

Data Analytics Specialization – Track C
