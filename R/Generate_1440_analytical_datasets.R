#####################################################################################
# Title: Visual function and circadian rest-activity rhythms in US 
#       older adults: The National Health and Aging Trends Study
#
#
# aim: combine visual function, accelerometer data, and covariates
#######################################################################################

rm(list=ls())
library(dplyr)
library(nnet)
library(mice)
library(rstudioapi)

# Automatically set working directory to the current script location
if (requireNamespace("rstudioapi", quietly = TRUE)) {
  setwd(dirname(rstudioapi::getActiveDocumentContext()$path))
} else {
  stop("Please install the 'rstudioapi' package to automatically set the working directory.")
}

getwd()

combine = read.csv("../Generated data/csv/combine_r11.csv")
rar_cos = read.csv("../Generated data/csv/r11_rar_cosinor.csv")
rar_nonpar = read.csv("../Generated data/csv/r11_rar_nonpar.csv")
ac_1440= read.csv("../Generated data/csv/log_ac_1440.csv")

weight = read.csv("../Generated data/csv/r11_accel_summ.csv")


merge1 = merge(combine, rar_cos, by='spid', all = FALSE)
merge2 = merge(merge1, rar_nonpar,by='spid', all.x = TRUE)


# Check the missing situation
colnames(merge2)
pre_anlz = merge2[,c("spid","gender","race","r11_livearrg","r11dresid","hw11_weigh","hw11_tallft","hw11_tallin","r11_bmicat",
                 "r11_depr","r11anxiety","r11_hbp","r11_diab","r11_hf","r11_hd",
                 "r11_ld","r11_cancer","r11_stroke","r11_art","r11_ost","r11_age",
                 "educ","r11_eversmoke","sleep_diff_r11","gait_speed_r11","slow_gait_r11",
                 "mo11insdwalkr","mo11insdwlchr","mo11insdsctr",
                 "r11cont_vdist","r11cont_vnear","r11cont_vcontrast","r11_vdistance","r11_vnear","r11_vcontrast",
                 "r11_cog","day_count","r11_accl_w","r11_accl_strat","r11_accl_unit")]
colnames(weight)
pre_anlz = cbind(pre_anlz,weight[,19:76])

# get the full sample
anlz_all = pre_anlz
anlz_all$r11_vdistance = ifelse(anlz_all$day_count<3 | (is.na(anlz_all$r11_vdistance) == TRUE | is.na(anlz_all$r11_vnear) == TRUE | is.na(anlz_all$r11_vcontrast) == TRUE), NA, anlz_all$r11_vdistance)
anlz_all$r11_vnear = ifelse(anlz_all$day_count<3 | (is.na(anlz_all$r11_vdistance) == TRUE | is.na(anlz_all$r11_vnear) == TRUE | is.na(anlz_all$r11_vcontrast) == TRUE), NA, anlz_all$r11_vnear)
anlz_all$r11_vcontrast = ifelse(anlz_all$day_count<3 | (is.na(anlz_all$r11_vdistance) == TRUE | is.na(anlz_all$r11_vnear) == TRUE | is.na(anlz_all$r11_vcontrast) == TRUE), NA, anlz_all$r11_vcontrast)

# check missingness
sum(is.na(anlz_all$r11_vdistanc))
sum(is.na(anlz_all$r11_vnear))


# Impute missing values: single imputation when the missingness <5%--all covariates have <5% missingness, 
#                       the highest missingness is ~2% education
# The absolute gait speed has 58 missingness (8%), so we use slow_gait (which incorporate information from device use, attempt, and safety questions)
anlz_all$educ = ifelse(is.na(anlz_all$educ) == TRUE, 0, anlz_all$educ) # n= 16 missing
anlz_all$r11_bmicat = ifelse(is.na(anlz_all$r11_bmicat) == TRUE, 1,anlz_all$r11_bmicat) # n= 8 missing
anlz_all$r11_depr = ifelse(is.na(anlz_all$r11_depr) == TRUE, 0, anlz_all$r11_depr)
anlz_all$r11anxiety = ifelse(is.na(anlz_all$r11anxiety) == TRUE, 0, anlz_all$r11anxiety)
anlz_all$sleep_diff_r11 = ifelse(is.na(anlz_all$sleep_diff_r11) ==TRUE, 0, anlz_all$sleep_diff_r11)
anlz_all$r11_hbp = ifelse(is.na(anlz_all$r11_hbp) == TRUE, 1, anlz_all$r11_hbp)
anlz_all$r11_stroke = ifelse(is.na(anlz_all$r11_stroke) == TRUE, 0, anlz_all$r11_stroke)
anlz_all$r11_hf = ifelse(is.na(anlz_all$r11_hf) == TRUE, 0, anlz_all$r11_hf)
anlz_all$r11_hd = ifelse(is.na(anlz_all$r11_hd) == TRUE, 0, anlz_all$r11_hd)
anlz_all$r11_ld = ifelse(is.na(anlz_all$r11_ld) == TRUE, 0, anlz_all$r11_ld)
#anlz_all$r11_gait = ifelse(is.na(anlz_all$r11_gait) == TRUE, median(anlz_all$r11_gait,na.rm=TRUE), anlz_all$r11_gait) # n= 52
#anlz_all$r11_cancer = ifelse(is.na(anlz_all$r11_cancer) == TRUE, 0, anlz_all$r11_cancer)

# reorganize some variables
anlz_all$vdistance = ifelse(anlz_all$r11_vdistance>=1,1,
                            ifelse(anlz_all$r11_vdistance==0,0,NA))
anlz_all$r11_vcontrast2 = ifelse(anlz_all$r11cont_vcontrast>= 1.6, 0,
                                 ifelse(is.na(anlz_all$r11cont_vcontrast) == TRUE, NA, 1))
table(anlz_all$r11_vcontrast)
table(anlz_all$r11_vcontrast2)
anlz_all$v_loss = ifelse(anlz_all$r11_vdistance>=1 | anlz_all$r11_vnear>=1 | anlz_all$r11_vcontrast>=1, 1, 0)

#anlz_all$v_loss0 = ifelse(anlz_all$r11_vdistance>=1 | anlz_all$r11_vnear>=1 | anlz_all$r11_vcontrast2>=1, 1, 0)

combine_1440 = merge(anlz_all,ac_1440, by='spid') # N=747


write.csv(combine_1440,'../Generated data/anlz_vision_1440.csv')


