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

weight = read.csv("../Generated data/csv/r11_accel_summ.csv")


merge1 = merge(combine, rar_cos, by='spid', all = FALSE)
merge2 = merge(merge1, rar_nonpar,by='spid', all.x = TRUE)


# Check the missing situation
colnames(merge2)
anlz = merge2[,c("spid","gender","race","r11_livearrg","r11dresid","hw11_weigh","hw11_tallft","hw11_tallin","r11_bmicat",
                 "r11_depr","r11anxiety","r11_hbp","r11_diab","r11_hf","r11_hd",
                 "r11_ld","r11_cancer","r11_stroke","r11_art","r11_ost","r11_age",
                 "educ","r11_eversmoke","sleep_diff_r11","gait_speed_r11","slow_gait_r11",
                 "mo11insdwalkr","mo11insdwlchr","mo11insdsctr",
                 "r11cont_vdist","r11cont_vnear","r11cont_vcontrast","r11_vdistance","r11_vnear","r11_vcontrast",
                 "r11_cog","day_count","r11_total","r11_totall","r11_actmin","r11_astp",
                 "MESOR","amplitude","acrotime2","minimum","maximum","alpha","beta",
                 "F_pseudo","UpMesor","DownMesor","hours_above_mesor","r2","up_mesor_deriv_ext",
                 "day_count","RA_log","IV","IS","IV_30m","IS_30m","M10_log","S5_log","TM10_log","TS5_log",
                 "sd_M10_log","sd_S5_log","sd_TM10_log","sd_TS5_log","r11_accl_w","r11_accl_strat","r11_accl_unit")]
colnames(weight)
anlz2 = cbind(anlz,weight[,19:76])

ss = md.pattern(anlz)
write.csv(ss,"../Output/missingness.csv")

# Delete those without vision status and those PA <3 days
anlz_sub = anlz2[anlz2$day_count>=3,] # N = 738

anlz_sub = anlz_sub[is.na(anlz_sub$r11_vdistance) == FALSE & is.na(anlz_sub$r11_vnear) == FALSE & is.na(anlz_sub$r11_vcontrast) == FALSE,] # N = 728

# get the full sample
anlz_all = anlz2
anlz_all$r11_vdistance = ifelse(anlz2$day_count<3 | (is.na(anlz2$r11_vdistance) == TRUE | is.na(anlz2$r11_vnear) == TRUE | is.na(anlz2$r11_vcontrast) == TRUE), NA, anlz2$r11_vdistance)
anlz_all$r11_vnear = ifelse(anlz2$day_count<3 | (is.na(anlz2$r11_vdistance) == TRUE | is.na(anlz2$r11_vnear) == TRUE | is.na(anlz2$r11_vcontrast) == TRUE), NA, anlz2$r11_vnear)
anlz_all$r11_vcontrast = ifelse(anlz2$day_count<3 | (is.na(anlz2$r11_vdistance) == TRUE | is.na(anlz2$r11_vnear) == TRUE | is.na(anlz2$r11_vcontrast) == TRUE), NA, anlz2$r11_vcontrast)

anlz_all$r11cont_vdist = ifelse(anlz2$day_count<3 | (is.na(anlz2$r11_vdistance) == TRUE | is.na(anlz2$r11_vnear) == TRUE | is.na(anlz2$r11_vcontrast) == TRUE), NA, anlz2$r11cont_vdist)
anlz_all$r11cont_vnear = ifelse(anlz2$day_count<3 | (is.na(anlz2$r11_vdistance) == TRUE | is.na(anlz2$r11_vnear) == TRUE | is.na(anlz2$r11_vcontrast) == TRUE), NA, anlz2$r11cont_vnear)
anlz_all$r11cont_vcontrast = ifelse(anlz2$day_count<3 | (is.na(anlz2$r11_vdistance) == TRUE | is.na(anlz2$r11_vnear) == TRUE | is.na(anlz2$r11_vcontrast) == TRUE), NA, anlz2$r11cont_vcontrast)

# check missingness
sum(is.na(anlz_all$r11cont_vnear))
sum(is.na(anlz_all$r11cont_vcontrast))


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

anlz_all$v_loss0 = ifelse(anlz_all$r11_vdistance>=1 | anlz_all$r11_vnear>=1 | anlz_all$r11_vcontrast2>=1, 1, 0)

# move timing due to 24h limits
anlz_all$TS5_log = ifelse(anlz_all$TS5_log>720, anlz_all$TS5_log-1440,anlz_all$TS5_log)
anlz_all$DownMesor = ifelse(anlz_all$DownMesor<8, anlz_all$DownMesor+24,anlz_all$DownMesor)

# plot correlation matrix for pa variables
sub <- anlz_sub[,c("day_count","r11_total","r11_totall","r11_actmin","r11_astp",
                   "amplitude","MESOR","acrotime2","alpha","beta",
                   "r2","UpMesor","DownMesor","hours_above_mesor",
                   "RA_log","IV","IS","IV_30m","IS_30m","M10_log","S5_log","TM10_log","TS5_log",
                   "sd_M10_log","sd_S5_log","sd_TM10_log","sd_TS5_log")]

col_order <- c("day_count","r11_totall","hours_above_mesor","MESOR","amplitude","RA_log","acrotime2","alpha","beta",
               "UpMesor","DownMesor","TM10_log","TS5_log",
               "r2","IS","IS_30m","sd_M10_log","sd_S5_log","sd_TM10_log","sd_TS5_log","r11_astp","IV","IV_30m")

dat_sel <- sub[ , col_order]

# For Spearman, use cor(method = "spearman")
cors <- cor(dat_sel, method = "spearman", use = "pairwise.complete.obs")

cors_long <- as.data.frame(as.table(cors))
colnames(cors_long) <- c("Var1", "Var2", "Correlation")

# Ensure factors are in your specific order:
cors_long$Var1 <- factor(cors_long$Var1, levels = col_order)
cors_long$Var2 <- factor(cors_long$Var2, levels = col_order)

# Plot
ggplot(cors_long, aes(x = Var1, y = Var2, fill = Correlation)) +
  geom_tile() +
  geom_text(aes(label = sprintf("%.2f", Correlation)), size = 3, color = "black") +
  scale_fill_gradient2(low = "blue", high = "red", mid = "white",
                       midpoint = 0, limit = c(-1,1), space = "Lab",
                       name = "Spearman\nCorrelation") +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, vjust = 1, 
                                   size = 10, hjust = 1)) +
  coord_fixed()


write.csv(anlz_all,'../Generated data/anlz_vision_rar.csv')



