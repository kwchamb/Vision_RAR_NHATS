#####################################################################################
# Title: Visual function and circadian rest-activity rhythms in US 
#       older adults: The National Health and Aging Trends Study
#
#
# aim: sensitive analysis 2: use 1.6 as contrast sensitivity cut-off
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

anlz_sub <- read.csv("../Generated data/anlz_vision_rar.csv")

# pre-model orgnize variables
anlz_sub$r11_vdistance2 = ifelse(anlz_sub$r11_vdistance == 3, 2, anlz_sub$r11_vdistance)
anlz_sub$r11_cormor = anlz_sub$r11_hbp+anlz_sub$r11_diab+anlz_sub$r11_hd+anlz_sub$r11_hf+anlz_sub$r11_stroke+anlz_sub$r11_ld

anlz_sub$r11_num_cor = ifelse(anlz_sub$r11_cormor==0 , 0,
                              ifelse(anlz_sub$r11_cormor==1, 1,
                                     ifelse(anlz_sub$r11_cormor==2,2,3)))

# log-transformed beta due to heavy right-skewed
anlz_sub$beta_log <- log(anlz_sub$beta)

# set the reference level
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

# study design:
nhats.dsgn <- svydesign(data= anlz_sub,id=~ r11_accl_unit, strata=~ r11_accl_strat, weights=~ r11_accl_w,  nest=TRUE)

# load functions
source("Functions.R")

v <- c("r11_vcontrast2")
rar <- c("amplitude", "MESOR", "acrotime2","alpha","beta_log","r2","RA_log","IV_30m","IS_30m")

# Model 1
mod1 <- mod("r11_vdistance2","amplitude",nhats.dsgn,"gender + race +r11_age + educ")
mod1 <- mod1[FALSE,]

for (i in v) {
  for (j in rar) {
    if (j != "beta_log") {
      new_row <- mod(i,j,nhats.dsgn,"gender + race +r11_age + educ")
      mod1 <- rbind(mod1, new_row)
    }
    else {
      new_row <- mod(i,j,nhats.dsgn,"gender + race +bs(r11_age,df=3) + educ")
      mod1 <- rbind(mod1, new_row)
    }
  }
}


write.csv(mod1,"../Output/CS2_mod1_categorical.csv")


# Model 2
mod2 <- mod("r11_vdistance2","amplitude",nhats.dsgn,"gender + race +r11_age+ educ+ r11_bmicat+r11_eversmoke+sleep_diff_r11+slow_gait_r11+r11_num_cor")
mod2 <- mod2[FALSE,]

for (i in v) {
  for (j in rar) {
    if (j != "beta_log") {
      new_row <- mod(i,j,nhats.dsgn,"gender + race +r11_age + educ + r11_bmicat+r11_eversmoke+sleep_diff_r11+slow_gait_r11+r11_num_cor")
      mod2 <- rbind(mod2, new_row)
    }
    else {
      new_row <- mod(i,j,nhats.dsgn,"gender + race + bs(r11_age,df=3) + educ + r11_bmicat+r11_eversmoke+sleep_diff_r11+slow_gait_r11+r11_num_cor")
      mod2 <- rbind(mod2, new_row)
    }
  }
}


write.csv(mod2,"../Output/CS2_mod2_categorical.csv")

# Model 3
mod3 <- mod("r11_vdistance2","amplitude",nhats.dsgn,"gender + race +r11_age + educ+ r11_bmicat+r11_eversmoke+sleep_diff_r11+slow_gait_r11+r11_num_cor+r11_depr+r11anxiety+r11_cog")
mod3 <- mod3[FALSE,]

for (i in v) {
  for (j in rar) {
    if (j != "beta_log") {
      new_row <- mod(i,j,nhats.dsgn,"gender + race +r11_age+ educ + r11_bmicat+r11_eversmoke+sleep_diff_r11+slow_gait_r11+r11_num_cor+r11_depr+r11anxiety+r11_cog")
      mod3 <- rbind(mod3, new_row)
    }
    else {
      new_row <- mod(i,j,nhats.dsgn,"gender + race +bs(r11_age,df=3)+ educ + r11_bmicat+r11_eversmoke+sleep_diff_r11+slow_gait_r11+r11_num_cor+r11_depr+r11anxiety+r11_cog")
      mod3 <- rbind(mod3, new_row)
    }
  }
}

write.csv(mod3,"../Output/CS2_mod3_categorical.csv")
