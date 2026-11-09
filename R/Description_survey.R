#####################################################################################
# Title: Visual function and circadian rest-activity rhythms in US 
#       older adults: The National Health and Aging Trends Study
#
# aim: survey-based description (Table 1)
#######################################################################################


rm(list=ls())
library(dplyr)
library(nnet)
library(mice)
library(splines)
library(mgcv)
library(ggplot2)
library(survey)
library(gtsummary)

# Automatically set working directory to the current script location
if (requireNamespace("rstudioapi", quietly = TRUE)) {
  setwd(dirname(rstudioapi::getActiveDocumentContext()$path))
} else {
  stop("Please install the 'rstudioapi' package to automatically set the working directory.")
}

getwd()

anlz_sub <- read.csv("../Generated data/anlz_vision_rar.csv")

anlz_sub$r11_vdistance2 = ifelse(anlz_sub$r11_vdistance == 3 | anlz_sub$r11_vdistance == 2, 1, anlz_sub$r11_vdistance)
anlz_sub$r11_cormor = anlz_sub$r11_hbp+anlz_sub$r11_diab+anlz_sub$r11_hd+anlz_sub$r11_hf+anlz_sub$r11_stroke+anlz_sub$r11_ld

anlz_sub$r11_num_cor = ifelse(anlz_sub$r11_cormor==0 , 0,
                              ifelse(anlz_sub$r11_cormor==1, 1,
                                     ifelse(anlz_sub$r11_cormor==2,2,3)))
anlz_sub$r11_residency = ifelse(anlz_sub$r11dresid == "1 Community", 1, 0)
anlz_sub$mobility = ifelse(anlz_sub$mo11insdwalkr== "1 EVERY TIME" | anlz_sub$mo11insdwalkr== "2 MOST TIMES", 1,
                           ifelse(anlz_sub$mo11insdwlchr== "1 EVERY TIME" | anlz_sub$mo11insdwlchr== "2 MOST TIMES",1,
                                  ifelse(anlz_sub$mo11insdsctr== "1 EVERY TIME" | anlz_sub$mo11insdsctr== "2 MOST TIMES",1,0)))
table(anlz_sub$mobility)

anlz_sub$r11_vdistance2 = relevel(factor(anlz_sub$r11_vdistance2),ref = '0')
anlz_sub$r11_vnear = relevel(factor(anlz_sub$r11_vnear),ref = '0')
anlz_sub$r11_vcontrast = relevel(factor(anlz_sub$r11_vcontrast),ref = '0')
anlz_sub$r11_vcontrast2 = relevel(factor(anlz_sub$r11_vcontrast2),ref = '0')
anlz_sub$v_loss = relevel(factor(anlz_sub$v_loss),ref = '0')
anlz_sub$v_loss0 = relevel(factor(anlz_sub$v_loss0),ref = '0')
anlz_sub$r11_num_cor = relevel(factor(anlz_sub$r11_num_cor),ref = "0")
anlz_sub$gender = relevel(factor(anlz_sub$gender),ref='male')
anlz_sub$race = relevel(factor(anlz_sub$race), ref = 'white')
anlz_sub$educ = relevel(factor(anlz_sub$educ), ref='0')
anlz_sub$sleep_diff_r11 = relevel(factor(anlz_sub$sleep_diff_r11), ref= '0')
anlz_sub$slow_gait_r11 = relevel(factor(anlz_sub$slow_gait_r11), ref = '0')
anlz_sub$r11_bmicat = relevel(factor(anlz_sub$r11_bmicat), ref = '0')
anlz_sub$r11_eversmoke = relevel(factor(anlz_sub$r11_eversmoke), ref = '0')
anlz_sub$r11_residency = relevel(factor(anlz_sub$r11_residency), ref = '0')
anlz_sub$mobility = relevel(factor(anlz_sub$mobility), ref = '0')
anlz_sub$day_count = as.numeric(as.character(anlz_sub$day_count))


nhats.dsgn <- svydesign(id=~ r11_accl_unit, strata=~ r11_accl_strat, weights=~ r11_accl_w, data = anlz_sub, nest=TRUE)

# Vision

Table1<- nhats.dsgn %>%
  tbl_svysummary(
    by = v_loss,                 
    include = c(r11_age,day_count, gender, race, educ,r11_bmicat,r11_eversmoke,sleep_diff_r11,slow_gait_r11,r11_num_cor,r11_depr,r11anxiety,r11_cog,r11_residency,mobility),        # Variables to include in the table
    type = list(day_count ~ "continuous"),
    statistic = list(
      all_continuous() ~ "{mean} ({sd})", # Mean (SD) for age
      all_categorical() ~ "{p}%"          # Percentages for gender
    ),
    digits = all_continuous() ~ 1         # Round continuous variables to 1 decimal
  ) %>%
  modify_header(label = "**Variable**") %>%
  add_p(
    test = list(
      all_continuous() ~ "svy.wald.test",   # The survey equivalent to ANOVA
      all_categorical() ~ "svy.chisq.test" # Rao-Scott adjusted Chi-Square
    ))%>%
  add_overall()

Table <-Table1[["table_body"]]
write.csv(Table,"../Output/Table 1(by vision)_svy.csv")


Table1<- nhats.dsgn %>%
  tbl_svysummary(
    by = r11_vdistance2,                 
    include = c(r11_age,day_count, gender, race, educ,r11_bmicat,r11_eversmoke,sleep_diff_r11,slow_gait_r11,r11_num_cor,r11_depr,r11anxiety,r11_cog,r11_residency,mobility),        # Variables to include in the table
    type = list(day_count ~ "continuous"),
    statistic = list(
      all_continuous() ~ "{mean} ({sd})", # Mean (SD) for age
      all_categorical() ~ "{p}%"          # Percentages for gender
    ),
    digits = all_continuous() ~ 1         # Round continuous variables to 1 decimal
  ) %>%
  modify_header(label = "**Variable**") %>%
  add_p(
    test = list(
      all_continuous() ~ "svy.wald.test",   # The survey equivalent to ANOVA
      all_categorical() ~ "svy.chisq.test" # Rao-Scott adjusted Chi-Square
    ))%>%
  add_overall()

Table <-Table1[["table_body"]]
write.csv(Table,"../Output/Table 1(by vdist)_svy.csv")


Table1<- nhats.dsgn %>%
  tbl_svysummary(
    by = r11_vnear,                 
    include = c(r11_age,day_count, gender, race, educ,r11_bmicat,r11_eversmoke,sleep_diff_r11,slow_gait_r11,r11_num_cor,r11_depr,r11anxiety,r11_cog,r11_residency,mobility),        # Variables to include in the table
    type = list(day_count ~ "continuous"),
    statistic = list(
      all_continuous() ~ "{mean} ({sd})", # Mean (SD) for age
      all_categorical() ~ "{p}%"          # Percentages for gender
    ),
    digits = all_continuous() ~ 1         # Round continuous variables to 1 decimal
  ) %>%
  modify_header(label = "**Variable**") %>%
  add_p(
    test = list(
      all_continuous() ~ "svy.wald.test",   # The survey equivalent to ANOVA
      all_categorical() ~ "svy.chisq.test" # Rao-Scott adjusted Chi-Square
    ))%>%
  add_overall()

Table <-Table1[["table_body"]]
write.csv(Table,"../Output/Table 1(by vnear)_svy.csv")


Table1<- nhats.dsgn %>%
  tbl_svysummary(
    by = r11_vcontrast,                 
    include = c(r11_age,day_count, gender, race, educ,r11_bmicat,r11_eversmoke,sleep_diff_r11,slow_gait_r11,r11_num_cor,r11_depr,r11anxiety,r11_cog,r11_residency,mobility),        # Variables to include in the table
    type = list(day_count ~ "continuous"),
    statistic = list(
      all_continuous() ~ "{mean} ({sd})", # Mean (SD) for age
      all_categorical() ~ "{p}%"          # Percentages for gender
    ),
    digits = all_continuous() ~ 1         # Round continuous variables to 1 decimal
  ) %>%
  modify_header(label = "**Variable**") %>%
  add_p(
    test = list(
      all_continuous() ~ "svy.wald.test",   # The survey equivalent to ANOVA
      all_categorical() ~ "svy.chisq.test" # Rao-Scott adjusted Chi-Square
    ))%>%
  add_overall()

Table <-Table1[["table_body"]]
write.csv(Table,"../Output/Table 1(by vcontrast)_svy.csv")
