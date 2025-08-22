# UAV Propeller Performance Analysis

## Project Overview
This repository contains a data science capstone project focused on analyzing, predicting, and optimizing the performance of propellers for Unmanned Aerial Vehicles (UAVs). The project leverages experimental and geometric data to build a predictive framework using machine learning, with further analysis performed using SQL and Tableau.

## Problem Statement
The increasing use of small UAVs in both civil and military sectors has highlighted significant challenges in propulsion system optimization. Designing efficient propellers requires balancing trade-offs between size, power, and weight against critical performance metrics like range and endurance. This project addresses the aerodynamic complexities unique to small UAVs to enhance their overall performance.

## Key Objectives
The primary goal is to develop a data-driven framework to accurately predict propeller performance. This involves using machine learning techniques to forecast key metrics—Thrust Coefficient, Power Coefficient, and Efficiency—based on the propeller's blade geometry and operational conditions (like RPM).

## Project Structure
uav-propeller-performance-analysis/
├── UAV_Propeller_Performance_Analysis.ipynb   # Main Jupyter Notebook for analysis
├── UAV_Propeller_Performance_Analysis.twbx    # Tableau Packaged Workbook for the project
├── experiment_vol1.csv                        # Cleaned Data: experimental data of vol1
|── experiment_vol1.xlsx                       # Raw data: experimental data of vol1
├── experiment_vol2.csv                        # Cleaned data: experimental data of vol2
├── experiment_vol2.xlsx                       # Raw data: experimental data of vol2
├── experiment_vol3.csv                        # Cleaned data: experimental data of vol3
├── experiment_vol3.xlsx                       # Raw data: experimental data of vol3
|── geom_vol1.csv                              # Cleaned Data: geometric data of vol1
|── geom_vol1.xlsx                             # Raw data: geometric data of vol1
|── geom_vol2.csv                              # Cleaned Data: geometric data of vol2
|── geom_vol2.xlsx                             # Raw data: geometric data of vol2
|── geom_vol3.csv                              # Cleaned Data: geomteric data of vol3
|── geom_vol3.xlsx                             # Raw data: geometric data of vol3
├── final_propeller_data.csv                   # Final cleaned trained propeller data
├── Merged databases to find propellers with negative or zero efficiency.sql        # SQL script (example)  
├── propellers with thrust coefficient less than 12%.sql                            # SQL script (example)
|── Reorder the database by efficiency.sql                                          # SQL script (example)
|── the least 100 performing propellers.sql                                         # SQL script (example)
├── .gitignore                                 # Git ignore file
└── README.md                                  # Project README

## Getting Started

### Prerequisites
To run this project, you will need:
- Python 3.8+
- `pip` (Python package installer)

### Installation
1. Clone the repository:
   ```bash
   git clone https://github.com/prakhar845/uav-propeller-performance-analysis.git
   cd uav-propeller-performance-analysis

2. Create and activate a virtual environment (recommended):
   python -m venv venv
   # On Windows:
   .\venv\Scripts\activate
   # On macOS/Linux:
   source venv/bin/activate

3. Install the required Python packages:
   pip install pandas numpy matplotlib seaborn scikit-learn openpyxl jupyter
   (Note: jupyter is needed to open and run the .ipynb notebook.)

### Running the Analysis
1. Ensure your virtual environment is active.

2. **Launch Jupyter Notebook:**
   jupyter notebook

3. In the Jupyter interface, open UAV_Propeller_Performance_Analysis.ipynb.

4. Run all cells in the notebook to execute the data pre-processing, feature engineering, visualizations, hypothesis tests, and machine learning model development.

## Datasets
The analysis is based on two main sets of data, each split into three volumes:

1. **Experimental Data:** Experiment_vol1.xlsx, Experiment_vol2.xlsx, Experiment_vol3.xlsx
The main flight dataset containing information on individual flights, including airline, origin, destination, timing, and a binary Delay indicator.

  1. Contains operational inputs and performance outputs from propeller tests.
  2. **Key Variables:** Propeller Diameter, Pitch, Advanced Ratio, RPM, Thrust Coefficient, Power Coefficient, Efficiency.

2. **Geometric Data:** Geom_vol1.xlsx, Geom_vol2.xlsx, Geom_vol3.xlsx
Detailed information about each airport, including its type, name, location (latitude/longitude), and elevation.

  1. Contains detailed measurements of the propeller blade geometry.
  2. **Key Variables:** Adimensional Chord (c/R), Adimensional Radius (r/R), Beta-Angle.


## Project Tasks
The project is structured into distinct phases, covering data engineering, machine learning, and business intelligence.

### Performance Queries:
  1. Identify the number of propellers with a thrust coefficient greater than 12%.
  2. Rank propellers in descending order based on their efficiency output.
  3. Find the 100 least-performing propellers based on power coefficient.
  4. Count the total number of propellers with negative or zero efficiency across all experiments.

### Data Preparation & Feature Engineering:
  1. Merge and append all Experiment and Geom data files.
  2. Calculate blade radius and chord distributions from the adimensional values.
  3. Compute the area of each propeller blade using numerical integration (numpy.trapz).
  4. Calculate the propeller disc area (A=πr^2).
  5. Engineer the Solidity feature, a critical performance indicator, calculated as the ratio of blade area to disc area.

### Exploratory Data Analysis (EDA):
  1. Investigate the relationship between Solidity and propeller performance metrics.
  2. Perform bivariate analysis between key variables (e.g., RPM vs. Thrust, Pitch vs. Efficiency).
  3. Create a correlation heatmap to understand multicollinearity between features.

### Machine Learning Modeling:
  1. **Objective:** Predict Thrust Coefficient, Power Coefficient, and Efficiency.
  2. **Technique:** Use the Gradient Boosting algorithm.

  3. **Methodology:**
     1. Train the initial model on propellers with 2 blades.
     2. Evaluate the model's performance on propellers with a different number of blades.
     3. **Compare three distinct models:**
        1. Model without missing value imputation.
        2. Model with missing value imputation.
        3. Model trained without the engineered Solidity feature.
     4. Analyze and visualize the performance differences between the three models.


### Tableau Dashboard:
   **Data Storytelling:**
   1. Create an interactive dashboard in Tableau to present the project's findings.
   2. Select appropriate chart types (e.g., scatter plots, bar charts, heatmaps) to visualize relationships between propeller geometry, operational inputs, and performance outputs.
   3. Design the dashboard to provide actionable insights for engineers and business stakeholders.

## Contributing
Contributions are welcome! If you have suggestions for improvements, new analysis ideas, or bug fixes, please:

1. Fork the repository.
2. Create a new branch (git checkout -b feature/your-feature-name).
3. Make your changes and commit them (git commit -m 'Add new feature').
4. Push to the branch (git push origin feature/your-feature-name).
5. Open a Pull Request.