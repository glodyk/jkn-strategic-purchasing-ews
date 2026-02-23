# ==========================================
# 02_pull_mart_data.R
# Purpose: Pull provider-month mart data
# ==========================================

source("R/01_connect_bigquery.R")

# ------------------------------------------
# 1. Define dataset and table
# ------------------------------------------

dataset_id <- "mart"
table_name <- "provider_month_agg"

sql_query <- paste0("
  SELECT *
  FROM `", project_id, ".", dataset_id, ".", table_name, "`
")

# ------------------------------------------
# 2. Run query
# ------------------------------------------

provider_month <- run_query(sql_query)

# ------------------------------------------
# 3. Basic check
# ------------------------------------------

message("Data preview:")
print(head(provider_month))

message("Number of rows:")
print(nrow(provider_month))

# ------------------------------------------
# End of file
# ------------------------------------------