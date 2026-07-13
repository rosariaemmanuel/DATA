####################
# Data Wrangling
#
# Data Wrangling session, Dar ECR Program
#
# Yuval Berman
# 25/05/2026
###################

#install packages
installed.packages("tidyverse")

# Load the tidyverse library: includes the whole tidyr, dplyr, readr...
library(tidyverse)

# Use read_csv from readr
df <- read_csv('VINASABA__Clinical_FORM_DEC2025.CSV')

# Let's check out what it looks like
View(df)

# Data exploration
head(df)
tail(df)
str(df)
summary(df)
class(df)

# Let's remove all NA's
df <- na.omit(df)

view (df)

# Let's look at column names
names(df)

# Use rename function to rename the columns
df <- rename(df,
             "conf_mic_u5" = "Conf_mic_u5",
             "test_ov5" = "TEST_OV5",
             "test_mic_u5" = "test mic u5")

# Did it work? Yes!
names(df)

## Filtering

View(df)

# We cannot have more confirmed cases than the number of tested
df <- filter(df, conf_u5 <= test_u5 & conf_ov5 <= test_ov5)

# Check there are no more negative values
summary(df)

### Aside (mentimeter Qn): how to calculate proportion
mutate(df, prop_rdt_u5 = conf_rdt_u5/test_rdt_u5)
## note: not assigned to df

# Use mutate() and case_when() to fix problems in the data
df <- mutate(df, adm1 = case_when(adm1 == "central" ~ "Central", TRUE ~ adm1),
            year = 2018)

View(df)

mutate(df,adm1=case_when(adm1=="central" ~ "Central", TRUE ~adm1),year=2018)

# Final activity: Create a new dataset (use the data you have cleaned!) that contains admin 1,
# confirmed under five cases and months filtered to only April confirmed cases. 
# Group these by adm1 (and summarise) to find the sum of confirmed cases!

# Select only required columns
df_final <- select(df, adm1, month, conf_u5)

# Filter just to April
df_final <- filter(df_final, month == "Apr")

# Group by admin 1 and summarise
df_final_group <- group_by(df_final, adm1)
df_final_summarised <- summarise(df_final_group, total_conf_u5 = sum(conf_u5))

# Most cases: In Central, with 1546 cases in the month of April...
df_final_summarised

# Done!
