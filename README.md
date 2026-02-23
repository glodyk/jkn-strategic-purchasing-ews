# JKN Strategic Purchasing Early Warning System

## Objective
To operationalize strategic purchasing within BPJS using a Bayesian Early Warning System based on provider-level claims data.

## Architecture
BigQuery → SQL Mart → R Feature Engineering → Modeling → Manuscript

## Data Source
- BPJS claims (RJTL & RITL)
- Processed in BigQuery

## Methodology
1. Provider-month aggregation
2. Risk feature engineering
3. Bayesian modeling
4. Early warning scoring

## Outputs
- Risk score per hospital
- Behavioral Risk Index
- Publication-ready manuscript

## Current Status
Infrastructure and pipeline skeleton created.
