library(readxl)
GenoStaphDATA_updated <- read_excel("WORKINGS/GenoStaphDATA- updated.xlsx")
View(GenoStaphDATA_updated)

library(readxl)
S_aureus_DNA_normalisations_batches <- read_excel("WORKINGS/S.aureus DNA normalisations batches.xlsx", 
                                                  sheet = "Batch 1&3")
View(S_aureus_DNA_normalisations_batches)

library(dplyr) 

# Inner_Join not appropriate cz deletes unmerged.
library(readxl)
Batch_Four <- read_excel("WORKINGS/S.aureus DNA normalisations batches.xlsx", 
                         sheet = "Batch 4")
View(Batch_Four)

Batch_Four_similar_updated <- left_join(Batch_Four, GenoStaphDATA_updated, by = "Lab no.")
Batch_Four_similar_updated_now <- right_join(GenoStaphDATA_updated, Batch_Four, by = "Lab no.")

library(readxl)
Batch_5_and_6 <- read_excel("WORKINGS/S.aureus DNA normalisations batches.xlsx", 
                            sheet = "Batch 5 & 6")
View(Batch_5_and_6)

Batch_5and6_similar <- right_join(GenoStaphDATA_updated, Batch_5_and_6, by = "Lab no.")


Batch_1and3_similar <- right_join(GenoStaphDATA_updated,S_aureus_DNA_normalisations_batches, by = "Lab no.")

library(readxl)
Batch7_and_8 <- read_excel("WORKINGS/S.aureus DNA normalisations batches.xlsx", 
                           sheet = "Batch 7&8")
View(Batch7_and_8)

Batch_7and8_similar <- right_join(GenoStaphDATA_updated, Batch_7_and_8, by = "Lab no.")

library(readxl)
Batch_2_and_9 <- read_excel("WORKINGS/S.aureus DNA normalisations batches.xlsx", 
                            sheet = "Batch2&9")
View(Batch_2_and_9)

Batch_2and9_similar <- right_join(GenoStaphDATA_updated, Batch_2_and_9, by = "Lab no.")

Batch_7AND8_similar <- right_join(Neonates_and_Staph_aureus_project_DATA, Batch_7and8_similar, by = "Lab no.")

Batch10_LB_Data <- right_join(batch10_epi2me_results, Batch10_final_results, by = "Barcode")

Batch11_LB_Data <- right_join(batch11_epi2me_results, Batch11_final_results, by = "Barcode")

Batch12_LB_Data <- right_join(batch12_epi2me_results, virulence_presence_matrix_Batch12, by = "Barcode")

Batch13_LB_Data <- right_join(batch13_epi2me_results, Batch13_json_results, by = "Barcode")

Batch14_LB_Data <- right_join(batch14_epi2me_results, Batch14_json_results, by = "Barcode")

Batch_10similar <- right_join(GenoStaphDATA_updated, Batch_10, by = "Lab no.")

Batch_11similar <- right_join(GenoStaphDATA_updated, Batch_11, by = "Lab no.")

Batch_12similar <- right_join(GenoStaphDATA_updated, Batch_12, by = "Lab no.")

Batch_13similar <- right_join(GenoStaphDATA_updated, Batch_13, by = "Lab no.")

Batch_14similar <- right_join(GenoStaphDATA_updated, Batch_14, by = "Lab no.")

MASTER_DATASET <- right_join(Master_Dataset_1_9_, Combined_master_dataset, by = "Lab no.")
