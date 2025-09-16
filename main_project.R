install.packages("dplyr")
install.packages("lubridate")
install.packages("hms")
install.packages("ggplot2")   
install.packages("MASS")      


#**ANALYSING AND LOADING DATASET**
df = read.csv("Operations Dataset.csv")
head(df)
str(df)
summary(df)

#**Pre-processing**
df = read.csv("Operations Dataset.csv", stringsAsFactors = FALSE)
head(df$Date, 10)

df$Date = as.Date(df$Date, format = "%m/%d/%Y")
head(df$Date, 10)



library(dplyr)
library(lubridate)
library(hms)


df$Date = as.Date(df$Date, format = "%m/%d/%Y")


df$Time = hms::as_hms(df$Time)


df$Hour = lubridate::hour(df$Time)


customers_by_hour = df %>%
  group_by(Date, Hour) %>%
  summarise(customers = sum(Number.of.Customers), .groups = "drop")

head(customers_by_hour)


# **Estimate λ (Mean Arrival Rate)**
lambda_hat = mean(customers_by_hour$customers)
lambda_hat

# **Check Poisson Assumptions**
# **Mean ≈ Variance for Poisson**

mean_customers = mean(customers_by_hour$customers)
var_customers = var(customers_by_hour$customers)
cat("Mean =", mean_customers, "\nVariance =", var_customers)
cat("\n As variance is greater than mean therefore there is negative binomial regression")

# **probability Calculations**

ppois(10, lambda=lambda_hat)

dpois(15, lambda=lambda_hat)

ppois(20, lambda=lambda_hat, lower.tail=FALSE)

qpois(0.95, lambda=lambda_hat)

set.seed(123)
rpois(20, lambda=lambda_hat)

# **Poisson Regression (GLM)**
model = glm(customers ~ Hour, family = poisson, data = customers_by_hour)
summary(model)

#**Data Analysis & Visualization**
#Observed vs Predicted (Poisson regression)
library(ggplot2)
customers_by_hour$pred = predict(model, type="response")

ggplot(customers_by_hour, aes(x=Hour)) + geom_point(aes(y=customers), color="blue", alpha=0.6) + geom_line(aes(y=pred), color="red", size=1.2) +
  labs(title="Observed vs Predicted Customer Arrivals (Poisson Regression)", x="Hour of Day", y="Number of Customers") + theme_minimal()

#Distribution: Observed vs Expected Poisson
obs_counts = table(customers_by_hour$customers)
lambda_hat = mean(customers_by_hour$customers)
expected_probs = dpois(as.numeric(names(obs_counts)), lambda=lambda_hat)
expected_counts = expected_probs * sum(obs_counts)
barplot(rbind(obs_counts, expected_counts), beside=TRUE, col=c("blue","red"),names.arg=names(obs_counts), legend.text=c("Observed","Expected (Poisson)"),args.legend=list(x="topright"),main="Observed vs Expected Distribution of Customer Arrivals")
  
daily = df %>%group_by(Date) %>%
  summarise(customers = sum(Number.of.Customers), .groups="drop")
mean(daily$customers); var(daily$customers)

#Results & Conclusion

cat(" Mean customers per hour:", mean_customers, "\n")
cat(" Variance in customers:", var_customers, "\n")
cat(" Model coefficients:\n")
print(coef(model))

if(var_customers > mean_customers) {
  cat("\nData shows overdispersion → Negative Binomial model may fit better.\n")
} else {
  cat("\nPoisson distribution fits well (variance ~ mean).\n")
}
