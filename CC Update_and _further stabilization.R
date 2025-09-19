# Clonal Complex updates on Master Dataset

library(readxl)
library(dplyr)


# Reading the updated cc file --Important step
cc_updates <- read_excel(
  "C:/Users/sulsowe/Documents/WORKINGS/COPY/Master Dataset_(1-9).xlsx"
) %>%
  mutate(
    Sample_ID = trimws(as.character(Sample_ID)),
    Clonal_Complex = trimws(as.character(Clonal_Complex))
  )

# Best practice: keep only what you need
cc_updates <- cc_updates %>%
  select(Sample_ID, Clonal_Complex)

# PREPARE MASTER DATASET: Prevent failed joins due to white-space or type-mismatch.
GRAND_DATASET <- read_excel(
  "C:/Users/sulsowe/Documents/WORKINGS/COPY/Combined_master_dataset.xlsx"
) %>%
  mutate(
    Sample_ID = trimws(as.character(Sample_ID)),
    Clonal_Complex = trimws(as.character(Clonal_Complex))
  )

# Join and Update CC safely
Master_UPDATED <- GRAND_DATASET %>%
  left_join(cc_updates, by = "Sample_ID", suffix = c("", "_new")) %>%
  mutate(
    Clonal_Complex = coalesce(Clonal_Complex_new, Clonal_Complex)
  ) %>%
  select(-Clonal_Complex_new)

# left_join() keeps all master samples
# coalesce(): uses updated CC if available, otherwise keeps the original CC
# No rows are lost
# No unrelated fields are touched
# This is the gold-standard update pattern

# Verify the update worked:

# Join Old and Updated CCs side-by-side
cc_comparison <- GRAND_DATASET %>%
  select(Sample_ID, Clonal_Complex_old = Clonal_Complex) %>%
  left_join(
    Master_UPDATED %>%
      select(Sample_ID, Clonal_Complex_new = Clonal_Complex),
    by = "Sample_ID"
  )

# Count actual changes correctly
sum(
  !is.na(cc_comparison$Clonal_Complex_old) &
    !is.na(cc_comparison$Clonal_Complex_new) &
    cc_comparison$Clonal_Complex_old != cc_comparison$Clonal_Complex_new
)
# Samples that gained CC for the first time
cc_comparison %>%
  filter(is.na(Clonal_Complex_old) & !is.na(Clonal_Complex_new))

# Replace the working dataset (only when satisfied)

GRAND_DATASET <- Master_UPDATED

# FURTHER CLEANING

#Replace NA or empty values only
dfm <- Master_UPDATED %>%
  mutate(
    Culture = if_else(
      is.na(Culture) | Culture == "",
      "staphylococcus aureus",          
      Culture))       # Value to keep when the condition is FALSE; Existing non-empty cells remain unchanged

# Exact value replacement in one column
dfm <- dfm %>%
  mutate(
    Culture = if_else(
      Culture == "Staph aureus",
      "staphylococcus aureus",
      Culture))

# Replace NA or empty values only in multiple columns
library(dplyr)

amr_virulence_cols_to_fix <- c(
  "blaZ","dfrG","tet(K)","msr(A)","tet(M)","tet(L)","grlA","fos(B)","mecA",
  "aac(6')-aph(2'')","fusB","qacD","erm(C)","cat(pC233)","aph(3')-III",
  "ant(6)-Ia","ant(9)-Ia","erm(A)","gyrA","qacB","qacJ","rpoB","aadD",
  "bleO","mph(C)","vga(A)","dfrB","fusC","erm(44)","mecA1","sal(A)",
  "fosD","Isa(A)","vga(A)V","fosB","cat(pC221)","str","fusA",
  
  
  "clfA,clfB","fnbA,fnbB","spa","cna","ebpS","coa,vwb","sak","hysA",
  "lip","nuc","hla/hly","hlb","hld","hlg,lukS-PV,lukF-PV","tst",
  "sea-e, seg-sei","eta,etb","cap operon","chp","isdA,isdB,isdC",
  "sfa,sfb","psmα, psmβ","agrA,agrB,agrC,agrD","sarA","saeR,saeS",
  "icaA,icaB,icaC,icaD","bap","aur","lipoteichoic acid","peptidoglycan"
)


dfm <- dfm %>%
  mutate(
    across(
      all_of(amr_virulence_cols_to_fix),
      ~ if_else(is.na(.) | trimws(.) == "", "No", .)
    )
  )



# Creating a new column and Converting ages in Days into new column
library(dplyr)

dfm <- dfm %>%
  mutate(
    Age_in_Days = case_when(
      is.na(Age) | is.na(`Age type`) ~ NA,
      
      tolower(`Age type`) %in% c("day", "days") ~ Age,
      
      tolower(`Age type`) %in% c("week", "weeks") ~ Age * 7,
      
      tolower(`Age type`) %in% c("month", "months") ~ Age * 30.44,
      
      tolower(`Age type`) %in% c("year", "years", "yr", "yrs") ~ Age * 365.25,
      
      TRUE ~ NA
    )
  )

