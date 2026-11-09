# Visual function and circadian rest-activity rhythms in US older adults

Code for the Manuscript titled "Visual function and circadian rest-activity rhythms in US older adults: The National Health and Aging Trends Study"

## Authors

Keran W. Chamberlin, Lacey H. Etzkorn, Joshua R. Ehrlich, Adam P. Spira, Jennifer A. Schrack

## Description

The aim of this manuscript is to investigate visual function in relation to 
1) accelerometer-derived rest-activity rhythm (RAR) metrics
2) 24-hour continuous activity patterns among older adults

## Data access

All data used in this project can be accseed through [NHATS](https://nhats.org/)

## Project process

### Extracting R11 variables

Software: [SAS](./SAS)

- NHATS_Addendum_to_Technical_Paper_5_SAS_Programming_Statements_R1-R14_Oct2025_R11.sas

  Generate prevalent Dementia based on the [NHATS Technical paper](https://nhats.org/nhats/methods-documentation?id=technical-papers)

- Data_extraction.sas
  
  Extract all relavant variables except circadian RARs
  

### Create RAR metrics

#### Nonparametric metrics

Software: [Python](./Python)

-  Accl_R11_1440_nonRAR.ipynb

   Using function accel_function_v2.py

- Accl_R11_1440_visualize_IS.ipynb
   
   Visulaizaing Interdaily Stability when using different time scales

- Accl_R11_1440_visualize_IV.ipynb

   Visualizing Intradaily Variability when using different time scales

- Accl_R11_1440_preFOSR.ipynb

   Prepare 1440 data before Function on scalor regression (FOSR)

#### Parametric metrics

Software: [R](./R)

- Accl_R11_1440_cosinor_curve.R

   Generate parametric RAR metrics: amplitude, acrophase, mesor, alpha, beta, and percent rhythm

### Generate the final analytical datasets

- Generate_analytical_datasets.R

   Generate dataset for aim 1

- Generate_1440_analytical_datasets.R

   Generate dataset for aim 2

### Primary analyses

Software: [R](./R)

- Description_survey.R

   Describe the weighted population characteristics

- Functions.R
 
   Functions used in survey-based linear regressions

- Analysis_categorical_vision.R

   Survey-based linear regression when visual function is categorical

- Analysis_continuous_vision.R

   Survey-based linear regression when visual function is continuous

- Multiple_comparison_correction.R

   Maltiple comprison correction within RAR groups

- Visulization_continuous_vision.R

   Visualization when the associations for continuous visual function is nonlinear 

- FOSR_vision_weight.R

   FOSR for overall visual function

- FOSR_vision_weight_vdist.R

   FOSR for distance acuity

- FOSR_vision_weight_vnear.R

   FOSR for near acuity

- FOSR_vision_weight_vcontrast.R

   FOSR for contrast sensitivity

### Sensitivity analyses

Software: [R](./R)

- Sen1_IS_IV.R

   Examine when IS/IV was calculated minute by minute

- Sen2_CS_cut_off.R

   Examine when contrast sensitvity cut-off changes

- Sen3_exclude_dementia.R

   Examine when dementia was excluded

- Sen4_exclude_nursing_home.R

   Examine when nursing homw residents were excluded 

- Sen5_exclude_mobility_problem.R

   Examine when excluding those with mobility problem

- Sen6_add_daycounts.R

   Examine IS when further adding day counts

- Sen7_restrict_greater5days.R

   Examine IS when restricting to those with >=6 days

- Sen8_FOSR_vision_weight.R

   Examine FOSR when restricting to those with >=6 days

- Sen8_FOSR_vision_weight_vdist.R

   Examine FOSR when restricting to those with >=6 days

- Sen8_FOSR_vision_weight_vnear.R

   Examine FOSR when restricting to those with >=6 days

- Sen8_FOSR_vision_weight_vcontrast.R

   Examine FOSR when restricting to those with >=6 days

