library(readr)
library(dplyr)
library(here)



file_path <- here("data", "database.csv")

homicides_raw <- read_csv(file_path, show_col_types = FALSE)

print(paste("Data loaded successfully with", nrow(homicides_raw), "rows and", ncol(homicides_raw), "columns."))

head(homicides_raw)


#Cleaning

homicides_clean <- homicides_raw %>%
  select(
    `Record ID`, Year, State, City, `Crime Type`, Weapon, 
    `Victim Sex`, `Victim Race`, `Victim Age`, 
    `Perpetrator Sex`, `Perpetrator Race`, `Perpetrator Age`, 
    Relationship # Text mining input
  ) %>%
  filter(
    !is.na(`Victim Age`), 
    !is.na(`Perpetrator Age`),
    `Perpetrator Sex` != "Unknown" 
  ) 
  

glimpse(homicides_clean)

write_csv(homicides_clean, here::here("data", "homicides_cleaned_final.csv"))