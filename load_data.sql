\copy dim_building          FROM 'data/dim_building.csv'          CSV HEADER;
\copy dim_meter             FROM 'data/dim_meter.csv'             CSV HEADER;
\copy fact_utility_interval FROM 'data/fact_utility_interval.csv' CSV HEADER;
\copy fact_anomaly          FROM 'data/fact_anomaly.csv'          CSV HEADER;
\copy fact_forecast         FROM 'data/fact_forecast.csv'         CSV HEADER;
