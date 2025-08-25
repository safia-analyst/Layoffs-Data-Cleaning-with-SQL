# 🗂️ Layoffs Data Cleaning with SQL

This project focuses on **cleaning and standardizing a layoffs dataset** using pure **SQL**.  
It simulates a real-world **data preparation pipeline** to make raw data ready for analysis, dashboards, or machine learning.

---

## 📌 Key Features

- 🔄 **Duplicate Removal**  
  Using `ROW_NUMBER()` and window functions to detect and delete duplicate records.

- 🧹 **Data Standardization**

  - Trim extra spaces from text columns (company, industry, country).
  - Normalize values with `UPDATE` statements.
  - Convert inconsistent industry/country names into a unified format.

- 📅 **Date Formatting**  
  Convert string-based dates into proper `DATE` type with `STR_TO_DATE()`.

- 🔍 **Fuzzy Matching**

  - `SOUNDEX()` to find phonetically similar company names.
  - `LEVENSHTEIN()` distance to detect near-duplicates.

- ⚠️ **Missing Values Handling**  
  Identifying null/empty values across all key fields and preparing for cleaning.

---

## 🛠️ SQL Operations Used

- **Window Functions** → `ROW_NUMBER()`
- **String Functions** → `TRIM()`, `LIKE`, `SOUNDEX()`
- **Date Functions** → `STR_TO_DATE()`
- **Fuzzy Matching** → `LEVENSHTEIN()`
- **Data Validation** → NULL & empty string checks

---

## 📂 Project Workflow

1. Import raw dataset `c_layoffs`.
2. Create a cleaned table `c_layoffs2`.
3. Apply duplicate removal.
4. Standardize textual fields.
5. Reformat dates into SQL `DATE`.
6. Detect fuzzy duplicates with SOUNDEX & Levenshtein.
7. Finalize cleaned dataset ready for analysis.

---

## 🚀 Purpose

This project demonstrates **Data Cleaning & Preparation** techniques directly in SQL,  
a crucial step in any **Data Analytics / Data Science / BI pipeline**.

---

## 📎 Example Queries

```sql
-- Remove duplicates
DELETE FROM c_layoffs2
WHERE row_num > 1;

-- Standardize industry names
UPDATE c_layoffs2
SET industry = 'Crypto'
WHERE industry LIKE 'Crypto%';

-- Reformat dates
UPDATE c_layoffs2
SET date = STR_TO_DATE(date, '%m/%d/%Y');
```
