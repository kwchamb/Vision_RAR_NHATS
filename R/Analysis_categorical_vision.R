#####################################################################################
# Title: Visual function and circadian rest-activity rhythms in US 
#       older adults: The National Health and Aging Trends Study
#
# aim: conduct the primary analysis: categorical visual function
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

table(anlz_sub[is.na(anlz_sub$v_loss)==FALSE,]$day_count)

# pre-model orgnize variables
anlz_sub$r11_vdistance2 = ifelse(anlz_sub$r11_vdistance == 3, 2, anlz_sub$r11_vdistance)
anlz_sub$r11_cormor = anlz_sub$r11_hbp+anlz_sub$r11_diab+anlz_sub$r11_hd+anlz_sub$r11_hf+anlz_sub$r11_stroke+anlz_sub$r11_ld

anlz_sub$r11_num_cor = ifelse(anlz_sub$r11_cormor==0 , 0,
                              ifelse(anlz_sub$r11_cormor==1, 1,
                                     ifelse(anlz_sub$r11_cormor==2,2,3)))
table(anlz_sub$r11_num_cor)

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

nhats.dsgn <- svydesign(data= anlz_sub,id=~ r11_accl_unit, strata=~ r11_accl_strat, weights=~ r11_accl_w,  nest=TRUE)

# function to conduct the regression:
# load functions
source("Functions.R")

# check the functional format for age
get_svy_lrt_p <- function(var, dsgn) {
  
  # Full model: age as natural spline
  f_spline <- as.formula(
    paste0(
      var, " ~ ",
      "gender + race + bs(r11_age, df = 3) + educ+ r11_bmicat+r11_eversmoke+sleep_diff_r11+slow_gait_r11+r11_num_cor+r11_depr+r11anxiety+r11_cog"
    )
  )
  
  # Reduced model: age as linear term
  f_linear <- as.formula(
    paste0(
      var, " ~ ",
      "gender + race +r11_age + educ+ r11_bmicat+r11_eversmoke+sleep_diff_r11+slow_gait_r11+r11_num_cor+r11_depr+r11anxiety+r11_cog"
    )
  )
  
  # Fit models
  mod_spline <- svyglm(f_spline, design = nhats.dsgn)
  mod_linear <- svyglm(f_linear, design = nhats.dsgn)
  
  # Design-based likelihood ratio test
  lrt <- anova(mod_linear, mod_spline, method = "LRT")
  
  # Extract p-value
  if ("p" %in% names(lrt)) {
    p_value <- lrt$p
  } else if ("p.value" %in% names(lrt)) {
    p_value <- lrt$p.value
  } else {
    stop("Could not find p-value. Use str(lrt) to inspect the object.")
  }
  
  return(p_value)
}

rar <- c("amplitude", "MESOR", "acrotime2","alpha","beta_log","r2","RA_log","IV_30m","IS_30m")
p <- rep(NA, length(rar))
for (i in 1:length(rar)) {
  var = rar[i]
  p[i] = get_svy_lrt_p(var,nhats.dsgn)
} 
p # age has nonlinear relationship only with logarithm beta, so only when logarithm beta as the outcome,
  # we will use more complex linear format


# create a loop for all metrics
v <- c("v_loss","r11_vdistance2","r11_vnear","r11_vcontrast")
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
      new_row <- mod(i,j,nhats.dsgn,"gender + race +bs(r11_age,df = 3) + educ")
      mod1 <- rbind(mod1, new_row)
    }
  }
}

write.csv(mod1,"../Output/mod1_categorical.csv")


# Model 2
mod2 <- mod("r11_vdistance2","amplitude",nhats.dsgn,"gender + race +r11_age + educ+ r11_bmicat+r11_eversmoke+sleep_diff_r11+slow_gait_r11+r11_num_cor")
mod2 <- mod2[FALSE,]

for (i in v) {
  for (j in rar) {
    if (j != "beta_log") {
      new_row <- mod(i,j,nhats.dsgn,"gender + race + r11_age+ educ + r11_bmicat+r11_eversmoke+sleep_diff_r11+slow_gait_r11+r11_num_cor")
      mod2 <- rbind(mod2, new_row)
    }
    else {
      new_row <- mod(i,j,nhats.dsgn,"gender + race + bs(r11_age,df= 3) + educ + r11_bmicat+r11_eversmoke+sleep_diff_r11+slow_gait_r11+r11_num_cor")
      mod2 <- rbind(mod2, new_row)
    }
  }
}

write.csv(mod2,"../Output/mod2_categorical.csv")

# Model 3
mod3 <- mod("r11_vdistance2","amplitude",nhats.dsgn,"gender + race +r11_age + educ+ r11_bmicat+r11_eversmoke+sleep_diff_r11+slow_gait_r11+r11_num_cor+r11_depr+r11anxiety+r11_cog")
mod3 <- mod3[FALSE,]

for (i in v) {
  for (j in rar) {
    if (j != "beta_log") {
      new_row <- mod(i,j,nhats.dsgn,"gender + race +r11_age + educ + r11_bmicat+r11_eversmoke+sleep_diff_r11+slow_gait_r11+r11_num_cor+r11_depr+r11anxiety+r11_cog")
      mod3 <- rbind(mod3, new_row)
    }
    else {
      new_row <- mod(i,j,nhats.dsgn,"gender + race +bs(r11_age,df=3) + educ + r11_bmicat+r11_eversmoke+sleep_diff_r11+slow_gait_r11+r11_num_cor+r11_depr+r11anxiety+r11_cog")
      mod3 <- rbind(mod3, new_row)
    }
  }
}


write.csv(mod3,"../Output/mod3_categorical.csv")

# check results for other covariates (especially age)

age_effect_size <- function (var) {
  formula <- paste(var,"~v_loss +gender + race +r11_age + educ + r11_bmicat+
                    r11_eversmoke+sleep_diff_r11+slow_gait_r11+r11_num_cor+
                    r11_depr+r11anxiety+r11_cog")
  mod = svyglm( as.formula(formula),design = nhats.dsgn)
  coef_point <- coef(mod)
  coef_CI <- confint(mod)
  res <- data.frame(
    term = names(coef_point),
    estimate = as.numeric(coef_point),
    conf.low = coef_CI[, 1],
    conf.high = coef_CI[, 2],
    comb = paste0(round(as.numeric(coef_point),3)," (",round(coef_CI[, 1],3),",",round(coef_CI[, 2],3),")")
  )
  return(res)
}

amplitude <- age_effect_size("amplitude")
mesor <- age_effect_size("MESOR")
acrotime <-age_effect_size('acrotime2')
alpha <- age_effect_size('alpha')
beta<- age_effect_size('beta_log')
r2 <- age_effect_size('r2')
ra <-age_effect_size('RA_log')
IV <- age_effect_size('IV_30m')
IS <- age_effect_size('IS_30m')
