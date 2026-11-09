###################################################################################
# Title: Visual function and circadian rest-activity rhythms in US 
#       older adults: The National Health and Aging Trends Study
#
# aim: create extended cosinor curve
###################################################################################

rm(list=ls())
library(ActCR)
library(haven)
library(tidyr)
library(dplyr)
library(ggplot2)
library(cosinor2)
library(extendedCosinor)
library(rstudioapi)

# Automatically set working directory to the current script location
if (requireNamespace("rstudioapi", quietly = TRUE)) {
  setwd(dirname(rstudioapi::getActiveDocumentContext()$path))
} else {
  stop("Please install the 'rstudioapi' package to automatically set the working directory.")
}

getwd()

pa <- read_sas("../Original Data/NHATS_Round_11_Accel_Det_File_V2.sas7bdat")

pa <- pa[order(pa$spid,pa$ag11dday),]

# Create a vector of column names
min_cols <- paste0("ag11dmeanmin", 1:1440)
# Replace -9 with NA in those columns
pa[ , min_cols][ pa[ , min_cols] == -9 ] <- NA
#impute NA with mean of the same minute of the same person
pa <- pa %>%
  group_by(spid) %>%
  mutate(across(all_of(min_cols), ~ ifelse(is.na(.), mean(., na.rm=TRUE), .))) %>%
  ungroup()

# select the valid days
pa_slct <- pa[pa$ag11dvalid == 1,]
pa_alone <- pa_slct[,-c(2,3,4)]

# Check missingness
p =colSums(is.na(pa_alone))
sum(p)  # 0 

# change the activity to log(activity)
pa_alone_log <- pa_alone %>%
  mutate(across(-1, log1p))

pa_alone <- pa_alone_log

pa_sum = data.frame(spid = id_list)

# extended cosine curve
id_list = unique(pa_alone$spid)

minimum = rep(NA,length(id_list))
maximum = rep(NA,length(id_list))
amplitude = rep(NA,length(id_list))
alpha = rep(NA,length(id_list))
beta = rep(NA,length(id_list))
acrotime2 = rep(NA,length(id_list))
F_pseudo = rep(NA,length(id_list))
r2 = rep(NA,length(id_list))
UpMesor = rep(NA,length(id_list))
DownMesor = rep(NA,length(id_list))
hours_above_mesor = rep(NA,length(id_list))
MESOR = rep(NA,length(id_list))
up_mesor_deriv_ext = rep(NA,length(id_list))


for (i in (1:length(id_list)))
{
  id = id_list[i]
  dat = pa_alone[pa_alone$spid == id,]
  count = c(t(dat[,-1]))
  cos_coeff = cosinorExtendedModel(x = count, window = 1,export_ts = TRUE)
  minimum[i] = cos_coeff[["estimates"]]$minimum
  maximum[i] = cos_coeff[["estimates"]]$maximum
  amplitude[i] = cos_coeff[["estimates"]]$amplitude_ext
  alpha[i] = cos_coeff[["estimates"]]$alpha
  beta[i] = cos_coeff[["estimates"]]$beta
  acrotime2[i] = cos_coeff[["estimates"]]$acrotime_ext
  F_pseudo[i] = cos_coeff[["estimates"]]$F_pseudo_ext
  r2[i] = cos_coeff[["estimates"]]$R2_ext
  UpMesor[i] = cos_coeff[["estimates"]]$up_mesor_ext
  DownMesor[i] = cos_coeff[["estimates"]]$down_mesor_ext
  hours_above_mesor[i] = cos_coeff[["estimates"]]$hours_above_mesor_ext
  MESOR[i] = cos_coeff[["estimates"]]$mesor_ext
  up_mesor_deriv_ext[i] = cos_coeff[["estimates"]]$up_mesor_deriv_ext
}

pa_sum$minimum = minimum
pa_sum$maximum = maximum
pa_sum$amplitude = amplitude
pa_sum$alpha = alpha
pa_sum$beta = beta
pa_sum$acrotime2 = acrotime2
pa_sum$F_pseudo = F_pseudo
pa_sum$r2 = r2
pa_sum$UpMesor = UpMesor
pa_sum$DownMesor = DownMesor
pa_sum$hours_above_mesor = hours_above_mesor
pa_sum$MESOR = MESOR
pa_sum$up_mesor_deriv_ext = up_mesor_deriv_ext

hist(pa_sum$minimum)
hist(pa_sum$MESOR)
hist(pa_sum$alpha)
summary(pa_sum$alpha)
hist(pa_sum$up_mesor_deriv_ext)
summary(pa_sum$up_mesor_deriv_ext)

corr = cor(pa_sum[-1,])

# Plot: Distribution of each derived metrics
pa_sum_long <- pivot_longer(pa_sum, cols = 2:14, names_to = "variable", values_to = "value")

ggplot(pa_sum_long, aes(x = value)) +
  geom_histogram(bins = 30, fill = "steelblue", color = "white") +
  facet_wrap(~ variable, scales = "free") +
  theme_minimal()
"../Generated data/csv/log_ac_1440.csv"

write.csv(pa_sum,file = '../Generated data/csv/r11_rar_cosinor.csv')
