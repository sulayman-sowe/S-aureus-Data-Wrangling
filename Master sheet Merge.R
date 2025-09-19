library(readxl)
library(dplyr)
library(purrr)

folder <- "C:/Users/sulsowe/Documents/WORKINGS/COPY/COPY2"

# List Excel files, excluding temporary "~$" lock files
all_files <- list.files(folder, pattern = "\\.xlsx?$", full.names = TRUE)
files <- all_files[!grepl("~\\$", basename(all_files))]

# Function to read a sheet and convert everything to character
read_as_character <- function(file) {
  df <- read_excel(file)
  df <- mutate_all(df, as.character)
  df$source_file <- basename(file)  # optional tracking
  df
}

combined_master <- files %>%
  map_df(read_as_character)

View(combined_master)



combined_df$`Date Of Request` <- as.Date(combined_df$`Date Of Request`)
str(combined_df)
unique(combined_df$`Date Of Request`)

# Convert dates safely using lubridate
library(lubridate) # provides tools that make it easy to parse and maipulate dates
combined_df$YourDateColumn_clean <- parse_date_time(
  combined_df$`Date Of Request`,
  orders = c("dmy", "mdy", "ymd", "d/m/y", "d-m-y", "m/d/y", "m-d-y")
)





str(Combined_master_dataset)

