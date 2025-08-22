USE uav_propellers;

WITH all_experiments AS (

SELECT ï»¿propeller_name, efficiency_output FROM experiment_vol1
UNION ALL
SELECT propeller_name, efficiency_output FROM experiment_vol2
UNION ALL
SELECT propeller_name, efficiency_output FROM experiment_vol3
)

SELECT

COUNT(DISTINCT ï»¿propeller_name) AS propellers_with_no_positive_efficiency
FROM

all_experiments
WHERE

efficiency_output <= 0;