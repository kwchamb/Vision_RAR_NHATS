#####################################################################################
# Title: Visual function and circadian rest-activity rhythms in US 
#       older adults: The National Health and Aging Trends Study
#
#
# aim: Conduct Benjamini-Hochberg Correction for each aspects of circadian RARs
#######################################################################################

rm(list=ls())
library(dplyr)
library(nnet)
library(mice)
library(splines)
library(mgcv)
library(ggplot2)
library(survey)
library(rstudioapi)

# Automatically set working directory to the current script location
if (requireNamespace("rstudioapi", quietly = TRUE)) {
  setwd(dirname(rstudioapi::getActiveDocumentContext()$path))
} else {
  stop("Please install the 'rstudioapi' package to automatically set the working directory.")
}

getwd()

mod3_cat <- read.csv("../Output/mod3_categorical.csv")
mod3_cont <- read.csv("../Output/mod3_continuous.csv")


bh_correction <- function(data,
                          p_col = NULL,
                          adjusted_p_col = "p_BH") {
  
  # Check that the P-value column exists
  if (!p_col %in% names(data)) {
    stop("Column '", p_col, "' was not found in the dataset.")
  }
  
  # Ensure P values are numeric
  data[[p_col]] <- as.numeric(data[[p_col]])
  
  # Check valid non-missing P values
  valid_p <- !is.na(data[[p_col]]) &
    is.finite(data[[p_col]]) &
    data[[p_col]] >= 0 &
    data[[p_col]] <= 1
  
  if (!any(valid_p)) {
    warning("No valid P values were found. BH-adjusted P values are NA.")
    data[[adjusted_p_col]] <- NA_real_
    return(data)
  }
  
  # Create BH-adjusted P-value column.
  # p.adjust() keeps NA values as NA.
  data[[adjusted_p_col]] <- NA_real_
  data[[adjusted_p_col]][valid_p] <- p.adjust(
    data[[p_col]][valid_p],
    method = "BH"
  )
  
  return(data)
}

################# amplitude ###########################
#put P values regarding rhythm strength in a dataframe
strength_cat <- mod3_cat[mod3_cat$RAR_Metric == "amplitude" | mod3_cat$RAR_Metric == "RA_log",]
strength_cont <- mod3_cont[mod3_cont$RAR_Metric == "amplitude" | mod3_cont$RAR_Metric == "RA_log",]

strength_cat <- strength_cat[,c("Vision_Variable","RAR_Metric","Overall_wald_P_value")]
# becaue distance acuity has two dummy variables, causing duplication
strength_cat <-unique(strength_cat)
strength_cat$type <- "cat"

strength_cont <- strength_cont[,c("Vision_Variable","RAR_Metric","Overall_wald_P_value")]
strength_cont$type <- 'cont'
strength_total <-rbind(strength_cat,strength_cont)

strength_output <- bh_correction(strength_total,p_col = "Overall_wald_P_value")

strength_output$significant_BH <- ifelse(
  !is.na(strength_output$p_BH) & strength_output$p_BH < 0.05,
  "Yes",
  "No"
)
write.csv(strength_output,"../Output/Rhythm_strength_adjusted_P.csv")

################# beta ###########################
# put P values regarding beta in a dataframe
shape_cat <- mod3_cat[mod3_cat$RAR_Metric == "beta_log" ,]
shape_cont <- mod3_cont[mod3_cont$RAR_Metric == "beta_log",]

shape_cat <- shape_cat[,c("Vision_Variable","RAR_Metric","Overall_wald_P_value")]
# becaue distance acuity has two dummy variables, causing duplication
shape_cat <-unique(shape_cat)
shape_cat$type <- "cat"

shape_cont <- shape_cont[,c("Vision_Variable","RAR_Metric","Overall_wald_P_value")]
shape_cont$type <- 'cont'
shape_total <-rbind(shape_cat,shape_cont)

shape_output <- bh_correction(shape_total,p_col = "Overall_wald_P_value")

shape_output$significant_BH <- ifelse(
  !is.na(shape_output$p_BH) & shape_output$p_BH < 0.05,
  "Yes",
  "No"
)
write.csv(shape_output,"../Output/Rhythm_shape_adjusted_P.csv")


################# rhythmicity ###########################
# put p value regarding regularity in a dataframe
regularity_cat <- mod3_cat[mod3_cat$RAR_Metric == "r2" ,]
regularity_cont <- mod3_cont[mod3_cont$RAR_Metric == "r2",]

regularity_cat <- regularity_cat[,c("Vision_Variable","RAR_Metric","Overall_wald_P_value")]
# becaue distance acuity has two dummy variables, causing duplication
regularity_cat <-unique(regularity_cat)
regularity_cat$type <- "cat"

regularity_cont <- regularity_cont[,c("Vision_Variable","RAR_Metric","Overall_wald_P_value")]
regularity_cont$type <- 'cont'
regularity_total <-rbind(regularity_cat,regularity_cont)

regularity_output <- bh_correction(regularity_total,p_col = "Overall_wald_P_value")

regularity_output$significant_BH <- ifelse(
  !is.na(regularity_output$p_BH) & regularity_output$p_BH < 0.05,
  "Yes",
  "No"
)
write.csv(regularity_output,"../Output/Rhythm_rhythmicity_adjusted_P.csv")

################# regularity ###########################
# put p value regarding regularity in a dataframe
regularity_cat <- mod3_cat[mod3_cat$RAR_Metric == "IS_30m",]
regularity_cont <- mod3_cont[mod3_cont$RAR_Metric == "IS_30m",]

regularity_cat <- regularity_cat[,c("Vision_Variable","RAR_Metric","Overall_wald_P_value")]
# becaue distance acuity has two dummy variables, causing duplication
regularity_cat <-unique(regularity_cat)
regularity_cat$type <- "cat"

regularity_cont <- regularity_cont[,c("Vision_Variable","RAR_Metric","Overall_wald_P_value")]
regularity_cont$type <- 'cont'
regularity_total <-rbind(regularity_cat,regularity_cont)

regularity_output <- bh_correction(regularity_total,p_col = "Overall_wald_P_value")

regularity_output$significant_BH <- ifelse(
  !is.na(regularity_output$p_BH) & regularity_output$p_BH < 0.05,
  "Yes",
  "No"
)
write.csv(regularity_output,"../Output/Rhythm_regularity_adjusted_P.csv")

################# fragmentation ###########################
#put p value regarding fragmentation in a dataframe
fragmentation_cat <- mod3_cat[mod3_cat$RAR_Metric == "IV_30m" ,]
fragmentation_cont <- mod3_cont[mod3_cont$RAR_Metric == "IV_30m",]

fragmentation_cat <- fragmentation_cat[,c("Vision_Variable","RAR_Metric","Overall_wald_P_value")]
# becaue distance acuity has two dummy variables, causing duplication
fragmentation_cat <-unique(fragmentation_cat)
fragmentation_cat$type <- "cat"

fragmentation_cont <- fragmentation_cont[,c("Vision_Variable","RAR_Metric","Overall_wald_P_value")]
fragmentation_cont$type <- 'cont'
fragmentation_total <-rbind(fragmentation_cat,fragmentation_cont)

fragmentation_output <- bh_correction(fragmentation_total,p_col = "Overall_wald_P_value")

fragmentation_output$significant_BH <- ifelse(
  !is.na(fragmentation_output$p_BH) & fragmentation_output$p_BH < 0.05,
  "Yes",
  "No"
)
write.csv(fragmentation_output,"../Output/Rhythm_fragmentation_adjusted_P.csv")