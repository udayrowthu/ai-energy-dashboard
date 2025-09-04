CREATE TABLE IF NOT EXISTS dim_building (
  building_id INT PRIMARY KEY,
  name TEXT,
  address TEXT,
  sq_ft INT,
  year_built INT,
  type TEXT
);
CREATE TABLE IF NOT EXISTS dim_meter (
  meter_id INT PRIMARY KEY,
  building_id INT,
  energy_type TEXT,
  utility_account TEXT,
  unit TEXT,
  emissions_factor_kg_per_unit FLOAT,
  price_per_unit FLOAT
);
CREATE TABLE IF NOT EXISTS fact_utility_interval (
  meter_id INT,
  ts_utc TIMESTAMP,
  usage_value FLOAT,
  cost_value FLOAT,
  estimated_flag INT,
  quality_flag INT
);
CREATE TABLE IF NOT EXISTS fact_anomaly (
  meter_id INT,
  ts_utc TIMESTAMP,
  is_anomaly INT,
  model_version TEXT
);
CREATE TABLE IF NOT EXISTS fact_forecast (
  meter_id INT,
  forecast_ts_utc TIMESTAMP,
  yhat_usage FLOAT,
  yhat_cost FLOAT,
  yhat_co2_kg FLOAT,
  model_version TEXT
);
