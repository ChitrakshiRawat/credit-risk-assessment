str(app_df)
library(ggplot2)
library(dplyr)
library(data.table)
#Variation occurring within variables.
ggplot(data = final_data) +
         geom_bar(mapping = aes( x = CODE_GENDER))
final_data %>%
  count(CODE_GENDER)
gender <- app_df$CODE_GENDER
ggplot(data = final_data, mapping = aes(x = CODE_GENDER, y =ever_bad)) +
  geom_point(na.rm = TRUE)
final_data %>%
  count(CODE_GENDER,NAME_EDUCATION_TYPE) %>%
  ggplot(mapping = aes(x = CODE_GENDER, y = NAME_EDUCATION_TYPE)) +
  geom_tile(mapping = aes(fill = n))
#calculating WOE (weight of evidence)
install.packages("Information")
library(Information)
IV <- create_infotables(data = final_data, y = "ever_bad")
IV$Summary
woe_values_gender <- IV$Tables$CODE_GENDER$WOE
woe_values_gender
table_gender <- IV$Tables$CODE_GENDER
table_gender

woe_value_education <- IV$Tables$NAME_EDUCATION_TYPE
table_income <- IV$Tables$AMT_INCOME_TOTAL
table_INtype <- IV$Tables$NAME_INCOME_TYPE
table_housing <- IV$Tables$NAME_HOUSING_TYPE
table_childrn <- IV$Tables$CNT_CHILDREN
table_car <- IV$Tables$FLAG_OWN_CAR
table_realty <- IV$Tables$FLAG_OWN_REALTY
table_occupation <- IV$Tables$OCCUPATION_TYPE
table_family <- IV$Tables$CNT_FAM_MEMBERS
table_age <- IV$Tables$DAYS_BIRTH
DAYS_BIRTH <- final_data$DAYS_BIRTH / - 365
table_employment <- IV$Tables$DAYS_EMPLOYED
iv_data <- data.frame(IV$Summary)




