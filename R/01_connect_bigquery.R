# ==========================================
# 01_connect_bigquery.R
# Project: JKN Strategic Purchasing EWS
# Purpose: Establish connection to BigQuery
# ==========================================

# -----------------------------
# 1. Load libraries
# -----------------------------
library(bigrquery)
library(dplyr)

# -----------------------------
# 2. Configuration
# -----------------------------

# Ambil dari .Renviron (lebih aman)
project_id <- Sys.getenv("GCP_PROJECT_ID")

# Fallback jika belum set .Renviron
if (project_id == "") {
  project_id <- "bpjs-kediri"
}

# -----------------------------
# 3. Authentication
# -----------------------------
bq_auth()

message("Authenticated as:")
print(bq_auth())

# -----------------------------
# 4. Test connection
# -----------------------------
datasets <- bq_project_datasets(project_id)
message("Available datasets:")
print(datasets)

# -----------------------------
# 5. Helper function
# -----------------------------
run_query <- function(sql_query) {
  
  message("Running query...")
  
  tb <- bq_project_query(project_id, sql_query)
  df <- bq_table_download(tb)
  
  message("Query completed.")
  
  return(df)
}

# -----------------------------
# End of file
# -----------------------------