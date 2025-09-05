# Load required libraries
library(ggplot2)
library(reshape2)

# Sample data
mobiles <- data.frame(
  Mobile = c("Mobile A", "Mobile B", "Mobile C"),
  Battery_mAh = c(5000, 4500, 6000),
  Backup_hrs = c(24, 20, 28)
)

# Reshape data for comparison
mobiles_melt <- melt(mobiles, id.vars = "Mobile")

# Plot
ggplot(mobiles_melt, aes(x = Mobile, y = value, fill = variable)) +
  geom_bar(stat = "identity", position = "dodge") +
  labs(title = "Battery Capacity vs Backup Time",
       y = "Value",
       fill = "Metric") +
  theme_minimal()

#2)
# Sample data
crypto <- data.frame(
  Name = c("Bitcoin", "Ethereum", "Tether", "BNB", "Solana"),
  Market_Value = c(550, 250, 80, 40, 35)
)

# Compute percentages
crypto$Percentage <- round(crypto$Market_Value / sum(crypto$Market_Value) * 100, 1)

# Create labels
crypto$Label <- paste0(crypto$Name, " (", crypto$Percentage, "%)")

# Pie chart
pie(crypto$Market_Value, labels = crypto$Label, main = "Cryptocurrency Market Share", col = rainbow(5))

#3)

# Bar chart
ggplot(crypto, aes(x = reorder(Name, -Market_Value), y = Market_Value, fill = Name)) +
  geom_bar(stat = "identity") +
  labs(title = "Cryptocurrency Market Value",
       x = "Cryptocurrency",
       y = "Market Value (Billion USD)") +
  theme_minimal()

