# 🍽️ Poisson Distribution Project – Customer Arrivals at Balaji Restaurant  

## 📌 Project Overview  
This project applies the **Poisson distribution** to analyze customer arrivals at a restaurant. Using the **Balaji Operations Dataset**, we preprocess timestamped transaction data, aggregate customer counts by hour, and evaluate whether arrivals follow a Poisson process. The project also includes probability calculations, Poisson regression, and visualization of observed vs. predicted arrivals.  

---

## 📂 Dataset  
- **Source:** Balaji Operations Dataset (Kaggle)  
- **Columns used:**  
  - `Date` → transaction date  
  - `Time` → transaction time (HH:MM:SS)  
  - `Number.of.Customers` → count of customers  
- Data was aggregated into **customers per hour** for Poisson modeling.  

---

## ⚙️ Pre-processing Steps  
1. Convert `Date` column to proper date format (`YYYY-MM-DD`).  
2. Convert `Time` column to time object and extract **Hour of day**.  
3. Group data by **Date** and **Hour**, summing `Number.of.Customers`.  
4. Resulting dataset:  
   - `Date` | `Hour` | `customers`  

---

## 📊 Methods & Analysis  
- **Estimate λ (lambda):** average number of customers per hour.  
- **Check Poisson assumption:** Mean ≈ Variance.  
- **Probability calculations (using R functions):**  
  - `dpois()` → Probability of exactly *k* arrivals.  
  - `ppois()` → Probability of ≤ *k* or > *k* arrivals.  
  - `qpois()` → Quantiles (upper bounds for arrivals).  
  - `rpois()` → Random simulation of arrivals.  
- **Poisson Regression (`glm`)** → customers ~ hour of day.  
- **Visualization (base R / ggplot2):**  
  - Scatter of observed arrivals.  
  - Observed vs predicted arrivals.  
  - Observed vs expected Poisson distribution.  

---

## 🧮 Example R Code Snippets  

```r
# Probability of ≤ 10 customers in an hour
ppois(10, lambda=lambda_hat)

# Probability of exactly 15 customers
dpois(15, lambda=lambda_hat)

# Probability of more than 20 customers
ppois(20, lambda=lambda_hat, lower.tail=FALSE)

# 95% quantile
qpois(0.95, lambda=lambda_hat)

# Random simulation
set.seed(123)
rpois(20, lambda=lambda_hat)
```

---

## ✅ Results & Conclusion  
- Estimated λ (mean customers per hour) was computed from the dataset.  
- Variance was compared with the mean to check the Poisson assumption.  
- Probability calculations answered questions like:  
  - What’s the chance of ≤ 10 customers in an hour?  
  - What’s the probability of exactly 15 customers?  
- Poisson regression showed how arrivals vary by hour of day.  
- Goodness-of-fit tests revealed **overdispersion**, suggesting that while the Poisson distribution is useful for modeling arrivals, a **Negative Binomial model** may fit better in practice.  

---

## 📦 Requirements  
- R (≥ 4.0)  
- Required libraries:  
  ```r
  install.packages(c("dplyr","lubridate","hms","ggplot2","MASS"))
  ```

---

## 📖 References  
- Course PDFs: *Discrete Probability Distribution (P5)* and *Probability & Statistics Exp-7 (B136)*  
- Dataset: [Balaji Operations Dataset – Kaggle](https://www.kaggle.com/datasets/mabeltanhouying/operations-dataset/data)  

---

## 👨‍💻 Author  
Developed by **Panav Khungar** as part of Probability & Statistics coursework.  
