USE uav_propellers;

DESCRIBE experiment_vol1;

SELECT

COUNT(DISTINCT ï»¿propeller_name) AS number_of_propellers
FROM

experiment_vol1
WHERE

thrust_coefficient_output > 0.12;