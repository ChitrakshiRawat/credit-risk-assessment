#predictive power graphs
ggplot(iv_data, aes(x = reorder(Variable, IV), y = IV)) +
  geom_col(fill= "steelblue") +
  coord_flip() +
  labs(title = "Information Value",
       x = "variables",
       y = "information value")
#woe for age groups
ggplot(table_age, aes(x = DAYS_BIRTH, y = WOE)) + 
  geom_col(fill = "skyblue") +
  coord_flip() +
  labs(title = "WOE trend for age groups",
       x = "age groups",
       y = "weight of evidence")
#woe for count children
ggplot(table_childrn, aes( x = CNT_CHILDREN, y = WOE)) +
  geom_col(fill = "royalblue") +
  coord_flip() +
  labs( title = "WOE Trends For Count Children",
        x = "no. of children",
        y = "Weight Of Evidence")
#woe of occupation
ggplot(table_occupation, aes(x = OCCUPATION_TYPE, y = WOE)) +
  geom_col(fill = "lightcoral") +
  coord_flip() +
  labs(title = "WOE trends for Occupation",
       x = "occupation type",
       y = "Weight of Evidence")
#woe of gender 
ggplot(table_gender, aes(x= CODE_GENDER, y = WOE)) +
  geom_col(fill = "limegreen") +
  labs(title = " Weight of evidence for gender",
       x = "gender",
       y = " WOE")
#WOE of employment
ggplot(table_employment, aes(x = DAYS_EMPLOYED, y = WOE)) +
  geom_col(fill = "indianred") +
  coord_flip() +
  labs(title = "Weight of Evidence for days of employment",
       x = "days of employment",
       y = "WOE")
#WOE of income
ggplot(table_income, aes(x = AMT_INCOME_TOTAL, y = WOE)) +
  geom_col(fill = "seagreen") +
  coord_flip() +
  labs(title = "Weight of evidence for income",
       x = "income group",
       y = "WOE")

