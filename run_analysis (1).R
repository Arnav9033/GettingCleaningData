# ================================
# Getting and Cleaning Data Project
# ================================

# STEP 1: Load data

# Train data
X_train <- read.table("train/X_train.txt")
y_train <- read.table("train/y_train.txt")
subject_train <- read.table("train/subject_train.txt")

# Test data
X_test <- read.table("test/X_test.txt")
y_test <- read.table("test/y_test.txt")
subject_test <- read.table("test/subject_test.txt")

# Labels
features <- read.table("features.txt")
activity_labels <- read.table("activity_labels.txt")

# ================================
# STEP 2: Add column names
# ================================

colnames(X_train) <- features$V2
colnames(X_test) <- features$V2

colnames(y_train) <- "activity"
colnames(y_test) <- "activity"

colnames(subject_train) <- "subject"
colnames(subject_test) <- "subject"

# ================================
# STEP 3: Merge datasets
# ================================

train_data <- cbind(subject_train, y_train, X_train)
test_data <- cbind(subject_test, y_test, X_test)

full_data <- rbind(train_data, test_data)

# ================================
# STEP 4: Extract mean & std columns
# ================================

selected <- grep("mean\\(\\)|std\\(\\)", features$V2)
data_mean_std <- full_data[, c(1, 2, selected + 2)]

# ================================
# STEP 5: Add descriptive activity names
# ================================

data_mean_std$activity <- factor(
  data_mean_std$activity,
  levels = activity_labels$V1,
  labels = activity_labels$V2
)

# ================================
# STEP 6: Clean variable names
# ================================

names(data_mean_std) <- gsub("^t", "Time", names(data_mean_std))
names(data_mean_std) <- gsub("^f", "Frequency", names(data_mean_std))
names(data_mean_std) <- gsub("Acc", "Accelerometer", names(data_mean_std))
names(data_mean_std) <- gsub("Gyro", "Gyroscope", names(data_mean_std))
names(data_mean_std) <- gsub("Mag", "Magnitude", names(data_mean_std))
names(data_mean_std) <- gsub("BodyBody", "Body", names(data_mean_std))

# ================================
# STEP 7: Create tidy dataset
# ================================

library(dplyr)

tidy_data <- data_mean_std %>%
  group_by(subject, activity) %>%
  summarise(across(everything(), mean), .groups = "drop")

# ================================
# STEP 8: Save output
# ================================

write.table(tidy_data, "tidy_data.txt", row.names = FALSE)
View(tidy_data)