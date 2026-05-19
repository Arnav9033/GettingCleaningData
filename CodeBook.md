# Code Book

## Dataset Overview

The dataset contains sensor signals collected from a smartphone worn by subjects while performing different physical activities.

---

## Variables

### Subject

* `subject`
  Identifier of the subject (range: 1 to 30)

---

### Activity

* `activity`
  Type of activity performed:

  * WALKING
  * WALKING_UPSTAIRS
  * WALKING_DOWNSTAIRS
  * SITTING
  * STANDING
  * LAYING

---

## Measurements

The dataset includes measurements of mean and standard deviation for the following signals:

* Body acceleration
* Gravity acceleration
* Body gyroscope signals

---

## Signal Types

* **Time domain signals** (prefix: `Time`)
* **Frequency domain signals** (prefix: `Frequency`)

---

## Units

* Accelerometer signals are measured in **standard gravity units (g)**
* Gyroscope signals are measured in **radians per second (rad/s)**

---

## Example Variable Names

* `TimeBodyAccelerometer-mean()-X`
* `TimeBodyAccelerometer-std()-Y`
* `TimeBodyGyroscope-mean()-Z`
* `FrequencyBodyAccelerometer-mean()-X`
* `TimeBodyAccelerometerMagnitude-std()`

---

## Data Transformations

The following transformations were applied to the raw data:

1. Merged the training and test datasets into a single dataset
2. Extracted only the variables containing mean() and std()
3. Replaced numeric activity labels with descriptive activity names
4. Renamed variables to improve clarity:

   * `t` → `Time`
   * `f` → `Frequency`
   * `Acc` → `Accelerometer`
   * `Gyro` → `Gyroscope`
   * `Mag` → `Magnitude`
   * Removed duplicate terms like `BodyBody`
5. Created a second tidy dataset with the average of each variable for each subject and activity

---

## Final Dataset

* Contains 180 rows (30 subjects × 6 activities)
* Contains 68 variables
* Each row represents the average of each variable for a subject-activity pair

---

## Tidy Data Principles

The dataset adheres to tidy data standards:

* Each variable forms a column
* Each observation forms a row
* Each type of data is stored in a single table
