library(readxl)
MOP_UP_ <- read_excel("WORKINGS/MOP-UP .xlsx")
View(MOP_UP_)

MERGED_MOP_UP_SAMPLES <- read_excel("WORKINGS/MERGED MOP-UP SAMPLES.xlsx")
View(MERGED_MOP_UP_SAMPLES)

library(dplyr)
intersection_merge <- inner_join(MOP_UP_, MERGED_MOP_UP_SAMPLES, by = "Lab no.")
left <- left_join (MOP_UP_, MERGED_MOP_UP_SAMPLES, by = "Lab no.")

anti_join(MERGED_MOP_UP_SAMPLES, MOP_UP_, by = "Lab no.") #returns all rows in x without a match in y
Not_present <- anti_join(MERGED_MOP_UP_SAMPLES, MOP_UP_, by = "Lab no.") 

