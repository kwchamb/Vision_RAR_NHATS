#####################################################################################
# Title: Visual function and circadian rest-activity rhythms in US 
#       older adults: The National Health and Aging Trends Study
#
#
# aim: sensitive analysis 3: exclude those dementia cases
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

# rescale continuous variable
anlz_sub$r11cont_vdist = anlz_sub$r11cont_vdist * 10
anlz_sub$r11cont_vnear = anlz_sub$r11cont_vnear * 10
anlz_sub$r11cont_vcontrast = anlz_sub$r11cont_vcontrast * 10

# study design:
anlz_sub2 <- anlz_sub[anlz_sub$r11_cog == 0,]  # n = 640

nhats.dsgn <- svydesign(data= anlz_sub,id=~ r11_accl_unit, strata=~ r11_accl_strat, weights=~ r11_accl_w,  nest=TRUE)
nhats.dsgn.sub <- subset(nhats.dsgn, anlz_sub$r11_cog == 0)
table(nhats.dsgn.sub[['variables']]$r11_cog)
# load functions
source("Functions.R")

# categories
v <- c("v_loss","r11_vdistance2","r11_vnear","r11_vcontrast")
rar <- c("amplitude", "MESOR", "acrotime2","alpha","beta_log","r2","RA_log","IV_30m","IS_30m")

mod3 <- mod("r11_vdistance2","amplitude",nhats.dsgn,"gender + race +r11_age + educ+ r11_bmicat+r11_eversmoke+sleep_diff_r11+slow_gait_r11+r11_num_cor+r11_depr+r11anxiety")
mod3 <- mod3[FALSE,]

for (i in v) {
  for (j in rar) {
    if (j != "beta_log") {
      new_row <- mod(i,j,nhats.dsgn.sub,"gender + race +r11_age + educ + r11_bmicat+r11_eversmoke+sleep_diff_r11+slow_gait_r11+r11_num_cor+r11_depr+r11anxiety")
      mod3 <- rbind(mod3, new_row)
    }
    else {
      new_row <- mod(i,j,nhats.dsgn.sub,"gender + race +bs(r11_age,df=3) + educ + r11_bmicat+r11_eversmoke+sleep_diff_r11+slow_gait_r11+r11_num_cor+r11_depr+r11anxiety")
      mod3 <- rbind(mod3, new_row)
    }
  }
}

write.csv(mod3,"../Output/DemFree_mod3_categorical.csv")

# continuous
v <- c("r11cont_vdist","r11cont_vnear","r11cont_vcontrast")
rar <- c("amplitude", "MESOR", "acrotime2","alpha","beta_log","r2","RA_log","IV_30m","IS_30m")


mod3_cont <- mod_cont("r11cont_vdist","amplitude",nhats.dsgn,"gender + race +r11_age + educ+ r11_bmicat+r11_eversmoke+sleep_diff_r11+slow_gait_r11+r11_num_cor+r11_depr+r11anxiety")
mod3_cont <- mod3_cont[FALSE,]

for (i in v) {
  for (j in rar){
    if (j !="beta_log") {
      new_row <- mod_cont(i,j,nhats.dsgn.sub,"gender + race +r11_age + educ + r11_bmicat+r11_eversmoke+sleep_diff_r11+slow_gait_r11+r11_num_cor+r11_depr+r11anxiety")
      mod3_cont <- rbind(mod3_cont, new_row)
    }
    else {
      new_row <- mod_cont(i,j,nhats.dsgn.sub,"gender + race +bs(r11_age,df=3) + educ + r11_bmicat+r11_eversmoke+sleep_diff_r11+slow_gait_r11+r11_num_cor+r11_depr+r11anxiety")
      mod3_cont <- rbind(mod3_cont, new_row)
    }
  }
}  

write.csv(mod3_cont,"../Output/DemFree_mod3_continuous.csv")




############################################################################
############################################################################
# visualize non-linear
############################################################################
############################################################################

###################################################
# amplitude change with visual distance function
#####################################################

# function to conduct the regression:
mod1 <- svyglm(amplitude ~ r11cont_vdist + gender + race + r11_age + educ + r11_bmicat+
                 r11_eversmoke+sleep_diff_r11+slow_gait_r11+r11_num_cor+
                 r11_depr+r11anxiety, design = nhats.dsgn.sub)

mod2 = svyglm(amplitude ~ bs(r11cont_vdist, df = 3) + gender + race + r11_age + educ + r11_bmicat+
                r11_eversmoke+sleep_diff_r11+slow_gait_r11+r11_num_cor+
                r11_depr+r11anxiety,design = nhats.dsgn.sub)
anova(mod1, mod2) # 0.010
regTermTest(mod2, ~ bs(r11cont_vdist, df = 3), method = "LRT") # n=0.004


# plot how amplitude change with visual distance function
n_points = 200
a_grid <- seq(min(anlz_sub2$r11cont_vdist,na.rm = TRUE), max(anlz_sub2$r11cont_vdist,na.rm = TRUE), length.out = n_points)


newd <- data.frame( r11cont_vdist= a_grid, r11_age = mean(anlz_sub2$r11_age),
                    gender = factor("male", levels = mod2$xlevels$gender),
                    race = factor("white", levels = mod2$xlevels$race),
                    educ = factor("0", levels = mod2$xlevels$educ),
                    r11_bmicat = factor("0", levels = mod2$xlevels$r11_bmicat),
                    r11_eversmoke = 0,
                    r11_num_cor = factor("0", levels = mod2$xlevels$r11_num_cor),
                    sleep_diff_r11 = factor("0", levels = mod2$xlevels$sleep_diff_r11),
                    slow_gait_r11 = factor("0", levels = mod2$xlevels$slow_gait_r11),
                    r11_depr = 0,r11anxiety = 0,r11_cog = 0)

preds <- predict(mod2, newdata = newd, type = "response")


# extract the s(a) column (term name may be "s(a)" or similar)
preds = data.frame(preds)
f_a = preds$response
se = preds$SE

upper <- f_a + 1.96 * se
lower <- f_a - 1.96 * se

# plot f(a) and 95% CI vs a_grid
plot_df <- data.frame(
  a = a_grid,
  fit = f_a,
  upper = upper,
  lower = lower
)
dist_normal <- data.frame(min = -Inf, max = 3)
dist_mild <- data.frame(min = 3.001, max = 4.8 -0.001)
dist_severe <- data.frame(min = 4.8, max = Inf)


ggplot(plot_df, aes(x = a)) +
  geom_rect(
    data = dist_normal,
    aes(xmin = min, xmax = max, ymin = -Inf, ymax = Inf),
    inherit.aes = FALSE, fill = "lightblue", alpha = 0.4
  ) +
  geom_rect(
    data = dist_mild,
    aes(xmin = min, xmax = max, ymin = -Inf, ymax = Inf),
    inherit.aes = FALSE, fill = "lightyellow", alpha = 0.4
  ) +
  geom_rect(
    data = dist_severe,
    aes(xmin = min, xmax = max, ymin = -Inf, ymax = Inf),
    inherit.aes = FALSE, fill = "#FFE6E6", alpha = 0.4
  ) +
  #geom_point(data = anlz_sub,aes(x = r11cont_vnear, y= amplitude), color = "lightgrey")+
  geom_line(aes(y = fit), size = 1) +
  #geom_ribbon(aes(ymin = lower, ymax = upper), fill = "lightgrey", alpha = 0.3) +
  geom_line(aes(y = upper), linetype = "dashed") +
  geom_line(aes(y = lower), linetype = "dashed") +
  geom_text(aes(x = 6, y = 5.2, label = "italic(p) == 0.004"),parse = TRUE, size = 16 / .pt) +
  geom_rug(data = anlz_sub2, aes(x = r11cont_vdist), inherit.aes = FALSE, sides = "b") +
  labs(x = "Distance acuity, 0.1logMAR", y = "Amplitude, log(AC + 1)") +
  theme_bw()  +
  theme(
    axis.title.x = element_text(size = 16),
    axis.title.y = element_text(size = 16),
    axis.text.x = element_text(size = 14),
    axis.text.y = element_text(size = 10)
  )

ggsave(
  filename = "../Output/Demfree_vdist_amplitude_cont.tiff",   # desired filename
  plot = last_plot(),          # or your plot object
  width = 5,                   # width in inches
  height = 3,                  # height in inches
  dpi = 300,
  units = "in",
  device = "tiff"
)

#####################################################
# near acuity and amplitude
########################################################
mod1 <- svyglm(amplitude ~ r11cont_vnear + gender + race + r11_age + educ + r11_bmicat+
                 r11_eversmoke+sleep_diff_r11+slow_gait_r11+r11_num_cor+
                 r11_depr+r11anxiety, design = nhats.dsgn.sub)

mod2 = svyglm(amplitude ~ bs(r11cont_vnear, df = 3) + gender + race + r11_age + educ + r11_bmicat+
                r11_eversmoke+sleep_diff_r11+slow_gait_r11+r11_num_cor+
                r11_depr+r11anxiety,design = nhats.dsgn.sub)
anova(mod1, mod2) # 0.036
regTermTest(mod2, ~ bs(r11cont_vnear, df = 3), method = "LRT") # n=0.003


# plot how amplitude change with visual distance function
n_points = 200
a_grid <- seq(min(anlz_sub2$r11cont_vnear,na.rm = TRUE), max(anlz_sub2$r11cont_vnear,na.rm = TRUE), length.out = n_points)


newd <- data.frame( r11cont_vnear= a_grid, r11_age = mean(anlz_sub2$r11_age),
                    gender = factor("male", levels = mod2$xlevels$gender),
                    race = factor("white", levels = mod2$xlevels$race),
                    educ = factor("0", levels = mod2$xlevels$educ),
                    r11_bmicat = factor("0", levels = mod2$xlevels$r11_bmicat),
                    r11_eversmoke = 0,
                    r11_num_cor = factor("0", levels = mod2$xlevels$r11_num_cor),
                    sleep_diff_r11 = factor("0", levels = mod2$xlevels$sleep_diff_r11),
                    slow_gait_r11 = factor("0", levels = mod2$xlevels$slow_gait_r11),
                    r11_depr = 0,r11anxiety = 0,r11_cog = 0)

preds <- predict(mod2, newdata = newd, type = "response")


# extract the s(a) column (term name may be "s(a)" or similar)
preds = data.frame(preds)
f_a = preds$response
se = preds$SE

upper <- f_a + 1.96 * se
lower <- f_a - 1.96 * se

# plot f(a) and 95% CI vs a_grid
plot_df <- data.frame(
  a = a_grid,
  fit = f_a,
  upper = upper,
  lower = lower
)
near_normal <- data.frame(min = -Inf, max = 3)
near_impaired <- data.frame(min = 3.001, max = Inf)



ggplot(plot_df, aes(x = a)) +
  geom_rect(
    data = near_normal,
    aes(xmin = min, xmax = max, ymin = -Inf, ymax = Inf),
    inherit.aes = FALSE, fill = "lightblue", alpha = 0.4
  ) +
  geom_rect(
    data = near_impaired,
    aes(xmin = min, xmax = max, ymin = -Inf, ymax = Inf),
    inherit.aes = FALSE, fill = "#FFE6E6", alpha = 0.4
  ) +
  geom_line(aes(y = fit), size = 1) +
  #geom_ribbon(aes(ymin = lower, ymax = upper), fill = "lightgrey", alpha = 0.3) +
  geom_line(aes(y = upper), linetype = "dashed") +
  geom_line(aes(y = lower), linetype = "dashed") +
  geom_text(aes(x = 7, y = 5.4, label = "italic(p) == 0.003"),parse = TRUE, size = 16 / .pt) +
  geom_rug(data = anlz_sub2, aes(x = r11cont_vnear), inherit.aes = FALSE, sides = "b") +
  labs(x = "Near acuity, 0.1logMAR", y = "Amplitude, log(AC + 1)") +
  #labs(y = NULL) +
  theme_bw()  +
  theme(
    axis.title.x = element_text(size = 16),
    axis.title.y = element_text(size = 16),
    axis.text.x = element_text(size = 14),
    axis.text.y = element_text(size = 10)
  )

ggsave(
  filename = "../Output/Demfree_vnear_amplitude_cont.tiff",   # desired filename
  plot = last_plot(),          # or your plot object
  width = 5,                   # width in inches
  height = 3,                  # height in inches
  dpi = 300,
  units = "in",
  device = "tiff"
)

#####################################################
# near acuity and acrophase
########################################################
mod1 <- svyglm(acrotime2 ~ r11cont_vnear + gender + race + r11_age + educ + r11_bmicat+
                 r11_eversmoke+sleep_diff_r11+slow_gait_r11+r11_num_cor+
                 r11_depr+r11anxiety, design = nhats.dsgn.sub)

mod2 = svyglm(acrotime2 ~ bs(r11cont_vnear, df = 3) + gender + race + r11_age + educ + r11_bmicat+
                r11_eversmoke+sleep_diff_r11+slow_gait_r11+r11_num_cor+
                r11_depr+r11anxiety,design = nhats.dsgn.sub)
anova(mod1, mod2) # 0.046
regTermTest(mod2, ~ bs(r11cont_vnear, df = 3), method = "LRT") # n=0.15


# plot how acrotime2 change with visual distance function
n_points = 200
a_grid <- seq(min(anlz_sub2$r11cont_vnear,na.rm = TRUE), max(anlz_sub2$r11cont_vnear,na.rm = TRUE), length.out = n_points)


newd <- data.frame( r11cont_vnear= a_grid, r11_age = mean(anlz_sub2$r11_age),
                    gender = factor("male", levels = mod2$xlevels$gender),
                    race = factor("white", levels = mod2$xlevels$race),
                    educ = factor("0", levels = mod2$xlevels$educ),
                    r11_bmicat = factor("0", levels = mod2$xlevels$r11_bmicat),
                    r11_eversmoke = 0,
                    r11_num_cor = factor("0", levels = mod2$xlevels$r11_num_cor),
                    sleep_diff_r11 = factor("0", levels = mod2$xlevels$sleep_diff_r11),
                    slow_gait_r11 = factor("0", levels = mod2$xlevels$slow_gait_r11),
                    r11_depr = 0,r11anxiety = 0,r11_cog = 0)

preds <- predict(mod2, newdata = newd, type = "response")


# extract the s(a) column (term name may be "s(a)" or similar)
preds = data.frame(preds)
f_a = preds$response
se = preds$SE

upper <- f_a + 1.96 * se
lower <- f_a - 1.96 * se

# plot f(a) and 95% CI vs a_grid
plot_df <- data.frame(
  a = a_grid,
  fit = f_a,
  upper = upper,
  lower = lower
)
near_normal <- data.frame(min = -Inf, max = 3)
near_impaired <- data.frame(min = 3.001, max = Inf)



ggplot(plot_df, aes(x = a)) +
  geom_rect(
    data = near_normal,
    aes(xmin = min, xmax = max, ymin = -Inf, ymax = Inf),
    inherit.aes = FALSE, fill = "lightblue", alpha = 0.4
  ) +
  geom_rect(
    data = near_impaired,
    aes(xmin = min, xmax = max, ymin = -Inf, ymax = Inf),
    inherit.aes = FALSE, fill = "#FFE6E6", alpha = 0.4
  ) +
  geom_line(aes(y = fit), size = 1) +
  #geom_ribbon(aes(ymin = lower, ymax = upper), fill = "lightgrey", alpha = 0.3) +
  geom_line(aes(y = upper), linetype = "dashed") +
  geom_line(aes(y = lower), linetype = "dashed") +
  geom_text(aes(x = 7, y = 17, label = "italic(p) == 0.15"),parse = TRUE, size = 16 / .pt) +
  geom_rug(data = anlz_sub2, aes(x = r11cont_vnear), inherit.aes = FALSE, sides = "b") +
  labs(x = "Near acuity, 0.1logMAR", y = "Acrophase, hour") +
  #labs(y = NULL) +
  theme_bw()  +
  theme(
    axis.title.x = element_text(size = 16),
    axis.title.y = element_text(size = 16),
    axis.text.x = element_text(size = 14),
    axis.text.y = element_text(size = 10)
  )

ggsave(
  filename = "../Output/Demfree_vnear_acrotime2_cont.tiff",   # desired filename
  plot = last_plot(),          # or your plot object
  width = 5,                   # width in inches
  height = 3,                  # height in inches
  dpi = 300,
  units = "in",
  device = "tiff"
)


###################################################
# r2 change with visual distance function
#####################################################

# function to conduct the regression:
mod1 <- svyglm(r2 ~ r11cont_vdist + gender + race + r11_age + educ + r11_bmicat+
                 r11_eversmoke+sleep_diff_r11+slow_gait_r11+r11_num_cor+
                 r11_depr+r11anxiety, design = nhats.dsgn.sub)

mod2 = svyglm(r2 ~ bs(r11cont_vdist, df = 3) + gender + race + r11_age + educ + r11_bmicat+
                r11_eversmoke+sleep_diff_r11+slow_gait_r11+r11_num_cor+
                r11_depr+r11anxiety,design = nhats.dsgn.sub)
anova(mod1, mod2) # 0.035
regTermTest(mod2, ~ bs(r11cont_vdist, df = 3), method = "LRT") # n=0.023


# plot how r2 change with visual distance function
n_points = 200
a_grid <- seq(min(anlz_sub2$r11cont_vdist,na.rm = TRUE), max(anlz_sub2$r11cont_vdist,na.rm = TRUE), length.out = n_points)


newd <- data.frame( r11cont_vdist= a_grid, r11_age = mean(anlz_sub2$r11_age),
                    gender = factor("male", levels = mod2$xlevels$gender),
                    race = factor("white", levels = mod2$xlevels$race),
                    educ = factor("0", levels = mod2$xlevels$educ),
                    r11_bmicat = factor("0", levels = mod2$xlevels$r11_bmicat),
                    r11_eversmoke = 0,
                    r11_num_cor = factor("0", levels = mod2$xlevels$r11_num_cor),
                    sleep_diff_r11 = factor("0", levels = mod2$xlevels$sleep_diff_r11),
                    slow_gait_r11 = factor("0", levels = mod2$xlevels$slow_gait_r11),
                    r11_depr = 0,r11anxiety = 0,r11_cog = 0)

preds <- predict(mod2, newdata = newd, type = "response")


# extract the s(a) column (term name may be "s(a)" or similar)
preds = data.frame(preds)
f_a = preds$response
se = preds$SE

upper <- f_a + 1.96 * se
lower <- f_a - 1.96 * se

# plot f(a) and 95% CI vs a_grid
plot_df <- data.frame(
  a = a_grid,
  fit = f_a,
  upper = upper,
  lower = lower
)
dist_normal <- data.frame(min = -Inf, max = 3)
dist_mild <- data.frame(min = 3.001, max = 4.8 -0.001)
dist_severe <- data.frame(min = 4.8, max = Inf)


ggplot(plot_df, aes(x = a)) +
  geom_rect(
    data = dist_normal,
    aes(xmin = min, xmax = max, ymin = -Inf, ymax = Inf),
    inherit.aes = FALSE, fill = "lightblue", alpha = 0.4
  ) +
  geom_rect(
    data = dist_mild,
    aes(xmin = min, xmax = max, ymin = -Inf, ymax = Inf),
    inherit.aes = FALSE, fill = "lightyellow", alpha = 0.4
  ) +
  geom_rect(
    data = dist_severe,
    aes(xmin = min, xmax = max, ymin = -Inf, ymax = Inf),
    inherit.aes = FALSE, fill = "#FFE6E6", alpha = 0.4
  ) +
  #geom_point(data = anlz_sub,aes(x = r11cont_vnear, y= r2), color = "lightgrey")+
  geom_line(aes(y = fit), size = 1) +
  #geom_ribbon(aes(ymin = lower, ymax = upper), fill = "lightgrey", alpha = 0.3) +
  geom_line(aes(y = upper), linetype = "dashed") +
  geom_line(aes(y = lower), linetype = "dashed") +
  geom_text(aes(x = 6, y = 0.43, label = "italic(p) == 0.023"),parse = TRUE, size = 16 / .pt) +
  geom_rug(data = anlz_sub2, aes(x = r11cont_vdist), inherit.aes = FALSE, sides = "b") +
  labs(x = "Distance acuity, 0.1logMAR", y = "Percent rhythm") +
  theme_bw()  +
  theme(
    axis.title.x = element_text(size = 16),
    axis.title.y = element_text(size = 16),
    axis.text.x = element_text(size = 14),
    axis.text.y = element_text(size = 10)
  )

ggsave(
  filename = "../Output/Demfree_vdist_r2_cont.tiff",   # desired filename
  plot = last_plot(),          # or your plot object
  width = 5,                   # width in inches
  height = 3,                  # height in inches
  dpi = 300,
  units = "in",
  device = "tiff"
)


#####################################################
# near acuity and RA
########################################################
mod1 <- svyglm(RA_log ~ r11cont_vnear + gender + race + r11_age + educ + r11_bmicat+
                 r11_eversmoke+sleep_diff_r11+slow_gait_r11+r11_num_cor+
                 r11_depr+r11anxiety, design = nhats.dsgn.sub)

mod2 = svyglm(RA_log ~ bs(r11cont_vnear, df = 3) + gender + race + r11_age + educ + r11_bmicat+
                r11_eversmoke+sleep_diff_r11+slow_gait_r11+r11_num_cor+
                r11_depr+r11anxiety,design = nhats.dsgn.sub)
anova(mod1, mod2) # 0.03
regTermTest(mod2, ~ bs(r11cont_vnear, df = 3), method = "LRT") # n=0.003


# plot how RA_log change with visual distance function
n_points = 200
a_grid <- seq(min(anlz_sub2$r11cont_vnear,na.rm = TRUE), max(anlz_sub2$r11cont_vnear,na.rm = TRUE), length.out = n_points)



newd <- data.frame( r11cont_vnear= a_grid, r11_age = mean(anlz_sub2$r11_age),
                    gender = factor("male", levels = mod2$xlevels$gender),
                    race = factor("white", levels = mod2$xlevels$race),
                    educ = factor("0", levels = mod2$xlevels$educ),
                    r11_bmicat = factor("0", levels = mod2$xlevels$r11_bmicat),
                    r11_eversmoke = 0,
                    r11_num_cor = factor("0", levels = mod2$xlevels$r11_num_cor),
                    sleep_diff_r11 = factor("0", levels = mod2$xlevels$sleep_diff_r11),
                    slow_gait_r11 = factor("0", levels = mod2$xlevels$slow_gait_r11),
                    r11_depr = 0,r11anxiety = 0,r11_cog = 0)

preds <- predict(mod2, newdata = newd, type = "response")


# extract the s(a) column (term name may be "s(a)" or similar)
preds = data.frame(preds)
f_a = preds$response
se = preds$SE

upper <- f_a + 1.96 * se
lower <- f_a - 1.96 * se

# plot f(a) and 95% CI vs a_grid
plot_df <- data.frame(
  a = a_grid,
  fit = f_a,
  upper = upper,
  lower = lower
)
near_normal <- data.frame(min = -Inf, max = 3)
near_impaired <- data.frame(min = 3.001, max = Inf)



ggplot(plot_df, aes(x = a)) +
  geom_rect(
    data = near_normal,
    aes(xmin = min, xmax = max, ymin = -Inf, ymax = Inf),
    inherit.aes = FALSE, fill = "lightblue", alpha = 0.4
  ) +
  geom_rect(
    data = near_impaired,
    aes(xmin = min, xmax = max, ymin = -Inf, ymax = Inf),
    inherit.aes = FALSE, fill = "#FFE6E6", alpha = 0.4
  ) +
  geom_line(aes(y = fit), size = 1) +
  #geom_ribbon(aes(ymin = lower, ymax = upper), fill = "lightgrey", alpha = 0.3) +
  geom_line(aes(y = upper), linetype = "dashed") +
  geom_line(aes(y = lower), linetype = "dashed") +
  geom_text(aes(x = 7, y = 0.8, label = "italic(p) == 0.003"),parse = TRUE, size = 16 / .pt) +
  geom_rug(data = anlz_sub2, aes(x = r11cont_vnear), inherit.aes = FALSE, sides = "b") +
  labs(x = "Near acuity, 0.1logMAR", y = "Relative amplitude") +
  #labs(y = NULL) +
  theme_bw()  +
  theme(
    axis.title.x = element_text(size = 16),
    axis.title.y = element_text(size = 16),
    axis.text.x = element_text(size = 14),
    axis.text.y = element_text(size = 10)
  )

ggsave(
  filename = "../Output/Demfree_vnear_RA_log_cont.tiff",   # desired filename
  plot = last_plot(),          # or your plot object
  width = 5,                   # width in inches
  height = 3,                  # height in inches
  dpi = 300,
  units = "in",
  device = "tiff"
)


#####################################################
# near acuity and IV
########################################################
mod1 <- svyglm(IV_30m ~ r11cont_vnear + gender + race + r11_age + educ + r11_bmicat+
                 r11_eversmoke+sleep_diff_r11+slow_gait_r11+r11_num_cor+
                 r11_depr+r11anxiety, design = nhats.dsgn.sub)
summary(mod1)

mod2 = svyglm(IV_30m ~ bs(r11cont_vnear, df = 3) + gender + race + r11_age + educ + r11_bmicat+
                r11_eversmoke+sleep_diff_r11+slow_gait_r11+r11_num_cor+
                r11_depr+r11anxiety,design = nhats.dsgn.sub)
anova(mod1, mod2) # 0.05
regTermTest(mod2, ~ bs(r11cont_vnear, df = 3), method = "LRT") # n=0.1


# plot how IV_30m change with visual distance function
n_points = 200
a_grid <- seq(min(anlz_sub2$r11cont_vnear,na.rm = TRUE), max(anlz_sub2$r11cont_vnear,na.rm = TRUE), length.out = n_points)



newd <- data.frame( r11cont_vnear= a_grid, r11_age = mean(anlz_sub2$r11_age),
                    gender = factor("male", levels = mod2$xlevels$gender),
                    race = factor("white", levels = mod2$xlevels$race),
                    educ = factor("0", levels = mod2$xlevels$educ),
                    r11_bmicat = factor("0", levels = mod2$xlevels$r11_bmicat),
                    r11_eversmoke = 0,
                    r11_num_cor = factor("0", levels = mod2$xlevels$r11_num_cor),
                    sleep_diff_r11 = factor("0", levels = mod2$xlevels$sleep_diff_r11),
                    slow_gait_r11 = factor("0", levels = mod2$xlevels$slow_gait_r11),
                    r11_depr = 0,r11anxiety = 0,r11_cog = 0)

preds <- predict(mod2, newdata = newd, type = "response")


# extract the s(a) column (term name may be "s(a)" or similar)
preds = data.frame(preds)
f_a = preds$response
se = preds$SE

upper <- f_a + 1.96 * se
lower <- f_a - 1.96 * se

# plot f(a) and 95% CI vs a_grid
plot_df <- data.frame(
  a = a_grid,
  fit = f_a,
  upper = upper,
  lower = lower
)
near_normal <- data.frame(min = -Inf, max = 3)
near_impaired <- data.frame(min = 3.001, max = Inf)



ggplot(plot_df, aes(x = a)) +
  geom_rect(
    data = near_normal,
    aes(xmin = min, xmax = max, ymin = -Inf, ymax = Inf),
    inherit.aes = FALSE, fill = "lightblue", alpha = 0.4
  ) +
  geom_rect(
    data = near_impaired,
    aes(xmin = min, xmax = max, ymin = -Inf, ymax = Inf),
    inherit.aes = FALSE, fill = "#FFE6E6", alpha = 0.4
  ) +
  geom_line(aes(y = fit), size = 1) +
  #geom_ribbon(aes(ymin = lower, ymax = upper), fill = "lightgrey", alpha = 0.3) +
  geom_line(aes(y = upper), linetype = "dashed") +
  geom_line(aes(y = lower), linetype = "dashed") +
  geom_text(aes(x = 7, y = 1.25, label = "italic(p) == 0.1"),parse = TRUE, size = 16 / .pt) +
  geom_rug(data = anlz_sub2, aes(x = r11cont_vnear), inherit.aes = FALSE, sides = "b") +
  labs(x = "Near acuity, 0.1logMAR", y = "IV") +
  #labs(y = NULL) +
  theme_bw()  +
  theme(
    axis.title.x = element_text(size = 16),
    axis.title.y = element_text(size = 16),
    axis.text.x = element_text(size = 14),
    axis.text.y = element_text(size = 10)
  )

ggsave(
  filename = "../Output/Demfree_vnear_IV_30m_cont.tiff",   # desired filename
  plot = last_plot(),          # or your plot object
  width = 5,                   # width in inches
  height = 3,                  # height in inches
  dpi = 300,
  units = "in",
  device = "tiff"
)

#####################################################
# IS change with visual distance 
#####################################################

# function to conduct the regression:
mod1 <- svyglm(IS_30m ~ r11cont_vdist + gender + race + r11_age + educ + r11_bmicat+
                 r11_eversmoke+sleep_diff_r11+slow_gait_r11+r11_num_cor+
                 r11_depr+r11anxiety, design = nhats.dsgn.sub)
summary(mod1)

mod2 = svyglm(IS_30m ~ bs(r11cont_vdist, df = 3) + gender + race + r11_age + educ + r11_bmicat+
                r11_eversmoke+sleep_diff_r11+slow_gait_r11+r11_num_cor+
                r11_depr+r11anxiety,design = nhats.dsgn.sub)
anova(mod1, mod2) # 0.007
summary(mod2)
regTermTest(mod2, ~ bs(r11cont_vdist, df = 3), method = "LRT") # n=0.002


# plot how IS_30m change with visual distance function
n_points = 200
a_grid <- seq(min(anlz_sub2$r11cont_vdist,na.rm = TRUE), max(anlz_sub2$r11cont_vdist,na.rm = TRUE), length.out = n_points)



newd <- data.frame( r11cont_vdist= a_grid, r11_age = mean(anlz_sub2$r11_age),
                    gender = factor("male", levels = mod2$xlevels$gender),
                    race = factor("white", levels = mod2$xlevels$race),
                    educ = factor("0", levels = mod2$xlevels$educ),
                    r11_bmicat = factor("0", levels = mod2$xlevels$r11_bmicat),
                    r11_eversmoke = 0,
                    r11_num_cor = factor("0", levels = mod2$xlevels$r11_num_cor),
                    sleep_diff_r11 = factor("0", levels = mod2$xlevels$sleep_diff_r11),
                    slow_gait_r11 = factor("0", levels = mod2$xlevels$slow_gait_r11),
                    r11_depr = 0,r11anxiety = 0,r11_cog = 0)

preds <- predict(mod2, newdata = newd, type = "response")


# extract the s(a) column (term name may be "s(a)" or similar)
preds = data.frame(preds)
f_a = preds$response
se = preds$SE

upper <- f_a + 1.96 * se
lower <- f_a - 1.96 * se

# plot f(a) and 95% CI vs a_grid
plot_df <- data.frame(
  a = a_grid,
  fit = f_a,
  upper = upper,
  lower = lower
)
dist_normal <- data.frame(min = -Inf, max = 3)
dist_mild <- data.frame(min = 3.001, max = 4.8 -0.001)
dist_severe <- data.frame(min = 4.8, max = Inf)


ggplot(plot_df, aes(x = a)) +
  geom_rect(
    data = dist_normal,
    aes(xmin = min, xmax = max, ymin = -Inf, ymax = Inf),
    inherit.aes = FALSE, fill = "lightblue", alpha = 0.4
  ) +
  geom_rect(
    data = dist_mild,
    aes(xmin = min, xmax = max, ymin = -Inf, ymax = Inf),
    inherit.aes = FALSE, fill = "lightyellow", alpha = 0.4
  ) +
  geom_rect(
    data = dist_severe,
    aes(xmin = min, xmax = max, ymin = -Inf, ymax = Inf),
    inherit.aes = FALSE, fill = "#FFE6E6", alpha = 0.4
  ) +
  #geom_point(data = anlz_sub,aes(x = r11cont_vnear, y= IS_30m), color = "lightgrey")+
  geom_line(aes(y = fit), size = 1) +
  #geom_ribbon(aes(ymin = lower, ymax = upper), fill = "lightgrey", alpha = 0.3) +
  geom_line(aes(y = upper), linetype = "dashed") +
  geom_line(aes(y = lower), linetype = "dashed") +
  geom_text(aes(x = 6, y = 0.6, label = "italic(p) == 0.002"),parse = TRUE, size = 16 / .pt) +
  geom_rug(data = anlz_sub2, aes(x = r11cont_vdist), inherit.aes = FALSE, sides = "b") +
  labs(x = "Distance acuity, 0.1logMAR", y = "IS") +
  theme_bw()  +
  theme(
    axis.title.x = element_text(size = 16),
    axis.title.y = element_text(size = 16),
    axis.text.x = element_text(size = 14),
    axis.text.y = element_text(size = 10)
  )

ggsave(
  filename = "../Output/Demfree_vdist_IS_30m_cont.tiff",   # desired filename
  plot = last_plot(),          # or your plot object
  width = 5,                   # width in inches
  height = 3,                  # height in inches
  dpi = 300,
  units = "in",
  device = "tiff"
)


#####################################################
# near acuity and IS
########################################################
mod1 <- svyglm(IS_30m ~ r11cont_vnear + gender + race + r11_age + educ + r11_bmicat+
                 r11_eversmoke+sleep_diff_r11+slow_gait_r11+r11_num_cor+
                 r11_depr+r11anxiety, design = nhats.dsgn.sub)
summary(mod1)

mod2 = svyglm(IS_30m ~ bs(r11cont_vnear, df = 3) + gender + race + r11_age + educ + r11_bmicat+
                r11_eversmoke+sleep_diff_r11+slow_gait_r11+r11_num_cor+
                r11_depr+r11anxiety,design = nhats.dsgn.sub)
anova(mod1, mod2) # 0.01
regTermTest(mod2, ~ bs(r11cont_vnear, df = 3), method = "LRT") # n=0.016


# plot how IS_30m change with visual distance function
n_points = 200
a_grid <- seq(min(anlz_sub2$r11cont_vnear,na.rm = TRUE), max(anlz_sub2$r11cont_vnear,na.rm = TRUE), length.out = n_points)



newd <- data.frame( r11cont_vnear= a_grid, r11_age = mean(anlz_sub2$r11_age),
                    gender = factor("male", levels = mod2$xlevels$gender),
                    race = factor("white", levels = mod2$xlevels$race),
                    educ = factor("0", levels = mod2$xlevels$educ),
                    r11_bmicat = factor("0", levels = mod2$xlevels$r11_bmicat),
                    r11_eversmoke = 0,
                    r11_num_cor = factor("0", levels = mod2$xlevels$r11_num_cor),
                    sleep_diff_r11 = factor("0", levels = mod2$xlevels$sleep_diff_r11),
                    slow_gait_r11 = factor("0", levels = mod2$xlevels$slow_gait_r11),
                    r11_depr = 0,r11anxiety = 0,r11_cog = 0)

preds <- predict(mod2, newdata = newd, type = "response")


# extract the s(a) column (term name may be "s(a)" or similar)
preds = data.frame(preds)
f_a = preds$response
se = preds$SE

upper <- f_a + 1.96 * se
lower <- f_a - 1.96 * se

# plot f(a) and 95% CI vs a_grid
plot_df <- data.frame(
  a = a_grid,
  fit = f_a,
  upper = upper,
  lower = lower
)
near_normal <- data.frame(min = -Inf, max = 3)
near_impaired <- data.frame(min = 3.001, max = Inf)



ggplot(plot_df, aes(x = a)) +
  geom_rect(
    data = near_normal,
    aes(xmin = min, xmax = max, ymin = -Inf, ymax = Inf),
    inherit.aes = FALSE, fill = "lightblue", alpha = 0.4
  ) +
  geom_rect(
    data = near_impaired,
    aes(xmin = min, xmax = max, ymin = -Inf, ymax = Inf),
    inherit.aes = FALSE, fill = "#FFE6E6", alpha = 0.4
  ) +
  geom_line(aes(y = fit), size = 1) +
  #geom_ribbon(aes(ymin = lower, ymax = upper), fill = "lightgrey", alpha = 0.3) +
  geom_line(aes(y = upper), linetype = "dashed") +
  geom_line(aes(y = lower), linetype = "dashed") +
  geom_text(aes(x = 7, y = 0.6, label = "italic(p) == 0.016"),parse = TRUE, size = 16 / .pt) +
  geom_rug(data = anlz_sub2, aes(x = r11cont_vnear), inherit.aes = FALSE, sides = "b") +
  labs(x = "Near acuity, 0.1logMAR", y = "IS") +
  #labs(y = NULL) +
  theme_bw()  +
  theme(
    axis.title.x = element_text(size = 16),
    axis.title.y = element_text(size = 16),
    axis.text.x = element_text(size = 14),
    axis.text.y = element_text(size = 10)
  )

ggsave(
  filename = "../Output/Demfree_vnear_IS_30m_cont.tiff",   # desired filename
  plot = last_plot(),          # or your plot object
  width = 5,                   # width in inches
  height = 3,                  # height in inches
  dpi = 300,
  units = "in",
  device = "tiff"
)

