# ===============================
# R Script: class_Ib.R
# Internship: AI_Omics_Internship_2025 - Module I
# ===============================

dir.create("raw_data", showWarnings = FALSE)
dir.create("clean_data", showWarnings = FALSE)
dir.create("scripts", showWarnings = FALSE)
dir.create("results", showWarnings = FALSE)
dir.create("plots", showWarnings = FALSE)

# -------------------------------
data <- read.csv("raw_data/patient_info.csv")

# -------------------------------

data$gender <- as.factor(data$gender)
data$age <- as.numeric(data$age)
data$bmi <- as.numeric(data$bmi)
data$diagnosis <- as.factor(data$diagnosis)

# Created binary variable for smoker status (Yes = 1, No = 0)
data$smoker_binary <- ifelse(data$smoker == "Yes", 1, 0)
data$smoker_binary <- as.factor(data$smoker_binary)

# -------------------------------
# Saving cleaned data
# -------------------------------
write.csv(data, "clean_data/patient_info_clean.csv", row.names = FALSE)

# -------------------------------
# View structure and summary
# -------------------------------
str(data)
summary(data)

