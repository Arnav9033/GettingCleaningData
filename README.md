# Getting and Cleaning Data Course Project

## Overview

This project is part of the Getting and Cleaning Data course by Johns Hopkins University on Coursera.

The goal of this project is to demonstrate the ability to collect, clean, and transform raw data into a tidy dataset suitable for analysis.

The dataset used is the Human Activity Recognition Using Smartphones Dataset.

---

## Files Included

* `run_analysis.R`
  R script that performs all data loading, cleaning, and transformation steps.

* `tidy_data.txt`
  Final tidy dataset containing the average of each variable for each activity and each subject.

* `CodeBook.md`
  Documentation describing variables, data transformations, and units.

---

## Processing Steps

The script performs the following steps:

1. Loads the training and test datasets
2. Merges the datasets into a single dataset
3. Extracts only the measurements on the mean and standard deviation
4. Replaces activity IDs with descriptive names
5. Renames variables to make them more descriptive
6. Creates a second tidy dataset with the average of each variable for each subject and activity
7. Displays the dataset using `View()`
8. Saves the final dataset as `tidy_data.txt`

---

## How to Run

1. Download and unzip the dataset
2. Set your working directory to the `UCI HAR Dataset` folder
3. Run the script:

   ```r
   source("run_analysis.R")
   ```
4. The output file `tidy_data.txt` will be created in the working directory

---

## Dependencies

* R (version 4.0 or higher recommended)
* `dplyr` package (used for grouping and summarization)

---

## Output Description

* The final dataset contains:

  * 180 rows (30 subjects × 6 activities)
  * 68 variables
* Each row represents the average of each variable for a specific subject and activity

---

## Notes

* The dataset follows tidy data principles:

  * Each variable forms a column
  * Each observation forms a row
  * Each type of observational unit forms a table
