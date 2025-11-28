app_df <- read.csv("application_record .csv") #converting app records into df
credit_df <- read.csv("credit_record.csv") # converting credit records into df
status_summary <- table(credit_df$STATUS) #creating frequency table for status of each client
print(status_summary)
# taking 2 3 4 & 5 as delinquent.
library(dplyr)
library(data.table)
credit_dt <- setDT(credit_df)
credit_dt[ ,seriously_delinquent:= as.integer(STATUS %in% c("2","3","4","5"))]
credit_dt
table(credit_dt$seriously_delinquent)
names(credit_dt)
client_label <- credit_dt[
  MONTHS_BALANCE >= -24,
  .(ever_bad = max(seriously_delinquent)), by=ID
]
client_label
table(client_label$ever_bad)
#bad client percentage 
cat("Bad Client Percentage: \n ", round(mean(client_label$ever_bad)*100,2))
final_data <- right_join(app_df,client_label, by= "ID")
names(final_data)

     
