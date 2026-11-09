#####################################################################################
# Title: Visual function and circadian rest-activity rhythms in US 
#       older adults: The National Health and Aging Trends Study
#
#
# aim: conduct survey-based function on scalar regression
#######################################################################################

rm(list=ls())
library(refund)
library(reshape2)
library(dplyr)
library(tidyr)
library(tidyverse)
library(ggplot2)
library(here)
library(tf)
library(tidyfun)
library(stringr)
library(purrr)
library(mgcv)
library(refundr)
library(broom)
library(MASS)

# Automatically set working directory to the current script location
if (requireNamespace("rstudioapi", quietly = TRUE)) {
  setwd(dirname(rstudioapi::getActiveDocumentContext()$path))
} else {
  stop("Please install the 'rstudioapi' package to automatically set the working directory.")
}

getwd()

anlz_sub <- read.csv("../Generated data/anlz_vision_1440.csv")

table(anlz_sub[is.na(anlz_sub$v_loss)==FALSE,]$day_count)

# pre-model orgnize variables
anlz_sub$r11_vdistance2 = ifelse(anlz_sub$r11_vdistance == 3, 2, anlz_sub$r11_vdistance)
anlz_sub$r11_cormor = anlz_sub$r11_hbp+anlz_sub$r11_diab+anlz_sub$r11_hd+anlz_sub$r11_hf+anlz_sub$r11_stroke+anlz_sub$r11_ld

anlz_sub$r11_num_cor = ifelse(anlz_sub$r11_cormor==0 , 0,
                              ifelse(anlz_sub$r11_cormor==1, 1,
                                     ifelse(anlz_sub$r11_cormor==2,2,3)))
table(anlz_sub$r11_num_cor)

# set the reference level
anlz_sub$r11_vdistance2 = relevel(factor(anlz_sub$r11_vdistance2),ref = '0')
anlz_sub$r11_vnear = relevel(factor(anlz_sub$r11_vnear),ref = '0')
anlz_sub$r11_vcontrast = relevel(factor(anlz_sub$r11_vcontrast),ref = '0')
anlz_sub$r11_vcontrast2 = relevel(factor(anlz_sub$r11_vcontrast2),ref = '0')
anlz_sub$v_loss = relevel(factor(anlz_sub$v_loss),ref = '0')
anlz_sub$r11_num_cor = relevel(factor(anlz_sub$r11_num_cor),ref = "0")
anlz_sub$gender = relevel(factor(anlz_sub$gender),ref='male')
anlz_sub$race = relevel(factor(anlz_sub$race), ref = 'white')
anlz_sub$educ = relevel(factor(anlz_sub$educ), ref='0')
anlz_sub$sleep_diff_r11 = relevel(factor(anlz_sub$sleep_diff_r11), ref= '0')
anlz_sub$slow_gait_r11 = relevel(factor(anlz_sub$slow_gait_r11), ref = '0')
anlz_sub$r11_bmicat = relevel(factor(anlz_sub$r11_bmicat), ref = '0')

anlz_sub <- anlz_sub[is.na(anlz_sub$v_loss)==FALSE,]


weight <- anlz_sub %>% dplyr::select(starts_with('w11agfinwgt'))

# Create a grouping vector: 48 groups, each repeated 30 times
half_hour_groups <- rep(1:48, each = 30)
Y <- anlz_sub %>%
  dplyr::select(starts_with("ag11dmeanmin")) %>%
  as.matrix()

Y_48 <- t(aggregate(t(Y), list(half_hour_groups), mean)[, -1])
# Create the new time grid for plotting and modeling (0.5 hours to 24.0 hours)
time_grid_hours <- seq(0.5, 24, length.out = 48)

# Fit the bam model on the compressed 48-point matrix
# We use k = 15 because we only have 48 data points across the curve now
fit_pffr <- pffr(Y_48 ~ r11_vdistance2 + gender + race + r11_age+ 
                   r11_bmicat + r11_eversmoke + sleep_diff_r11 + slow_gait_r11 +
                   r11_num_cor +r11_depr+r11anxiety+r11_cog, 
                 data = anlz_sub, 
                 algorithm = "bam", 
                 discrete = TRUE,
                 yind = time_grid_hours, 
                 sandwich = 'none',
                 weights = anlz_sub$r11_accl_w,
                 bs.yindex = list(bs = "ps", k = 15, m = c(2, 1)))

# extract beta of visual function
extract_beta_v <- function(fit, yind = time_grid_hours,var = 'v_loss') {
  
  nd1 <- data.frame(gender = anlz_sub$gender[1], race = anlz_sub$race[1], r11_age = 78,
                    r11_bmicat=factor("0", levels = c("0","1","2")),r11_eversmoke=0,
                    sleep_diff_r11=factor("0",levels = c("0","1")), slow_gait_r11=factor("0",levels = c("0","1")),
                    r11_num_cor=factor("0", levels = c("0","1","2")), r11_depr = 0,r11anxiety = 0, r11_cog = 1)
  nd0 <- data.frame(gender = anlz_sub$gender[1], race = anlz_sub$race[1], r11_age = 78,
                    r11_bmicat=factor("0", levels = c("0","1","2")),r11_eversmoke=0,
                    sleep_diff_r11=factor("0",levels = c("0","1")), slow_gait_r11=factor("0",levels = c("0","1")),
                    r11_num_cor=factor("0", levels = c("0","1","2")), r11_depr = 0,r11anxiety = 0,  r11_cog = 1)
  nd1[[var]] <- factor("1", levels = c("0","1"))
  nd0[[var]] <- factor("0", levels = c("0","1"))
  
  pred1 <- predict(fit, newdata = nd1, type = "terms")
  pred0 <- predict(fit, newdata = nd0, type = "terms")
  
  term_names <- names(pred1)
  
  # identify which column corresponds to "v"
  col_v = grep(paste0(":", var), term_names, value = TRUE)
  if (length(col_v) < 1) {
    stop("No matching terms found for '", var, 
         "'. Available terms: ", paste(term_names, collapse = ", "))
  }
  
  # sum contributions across all level-specific smooths
  sum1 <- Reduce(`+`, lapply(col_v, function(cn) pred1[[cn]]))
  sum0 <- Reduce(`+`, lapply(col_v, function(cn) pred0[[cn]]))
  
  beta_v <- sum1 - sum0
  
  return(as.numeric(beta_v))
}

beta_hat_0 <- extract_beta_v(fit_pffr,var = 'r11_vdistance2')

# ================================================
# refit using each replicate weight
# ================================================
R = 56
beta_hat_rep <- matrix(NA,nrow = R, ncol = length(time_grid_hours))

for (r in 1:R) {
    fit_r <- pffr (Y_48 ~r11_vdistance2 + gender + race + r11_age+ 
                   r11_bmicat + r11_eversmoke + sleep_diff_r11 + slow_gait_r11 +
                   r11_num_cor +r11_depr+r11anxiety+r11_cog, 
                 data = anlz_sub, 
                 algorithm = "bam", 
                 discrete = TRUE,
                 yind = time_grid_hours, 
                 sandwich = 'none',
                 weights = weight[,r],
                 bs.yindex = list(bs = "ps", k = 15, m = c(2, 1)))
  print(r)
  # extract the coefficeint curve on the same time grid
  beta_hat_rep[r,] <- extract_beta_v(fit_r, var='r11_vdistance2')
}


# ===============================================
# Calculate variance/covariance: 
# ===============================================
k <- 0.3  

D <- sweep(beta_hat_rep, 2, beta_hat_0, '-')

cov_hat <- (1 / (R * (1 - k)^2)) * t(D) %*% D
se_hat <- sqrt(diag(cov_hat))

# ================================================
# Pointwise CI for beta
# ===============================================
z = qnorm(0.975)
CI_lower <- beta_hat_0 -z * se_hat
CI_upper <- beta_hat_0 + z * se_hat

all_pw_sig_mins1 <- as.integer(CI_lower * CI_upper > 0)

# =================================================
# Simultaneuous CI
# =================================================
library(MASS)
# regularize if needed
eig_min <- min(eigen(cov_hat, only.values = TRUE)$values)
if (eig_min < 1e-8) cov_hat <- cov_hat + diag(1e-8, nrow(cov_hat))

n_sim <- 10000
sim_draws <- mvrnorm(n_sim, mu = rep(0, length(beta_hat_0)), Sigma = cov_hat)
max_t_sim <- apply(sim_draws, 1, function(row) max(abs(row / se_hat)))

q95_sim <- quantile(max_t_sim, 0.95)

CI_sim_lower <- beta_hat_0 - q95_sim * se_hat
CI_sim_upper <- beta_hat_0 + q95_sim * se_hat

all_sim_sig_mins1 <- as.integer(CI_sim_lower * CI_sim_upper > 0)


######################################################
# Method 2: FPCA-truncation for simultanuous CI
# removes comtributions to the simultaneuous band from 
# unstable, near-zero eigenvalue directions
#######################################################
# eigen decompose
eig <- eigen(cov_hat, symmetric = TRUE)
lambda <- eig$values
phi <- eig$vectors

plot(lambda[1:20], type = "b", log = "y")
# clear elbow at K = 15

# Guard against tiny negative eigenvalues from numerical noise
lambda[lambda < 0] <- 0

# Choose K via cumulative variance explained
cum_var <- cumsum(lambda) / sum(lambda)
n_sim <- 10000

# Choose K via cumulative variance explained
cum_var <- cumsum(lambda) / sum(lambda)
K <- which(cum_var >= 0.99)[1]  


cat("Selected K =", K, "out of", length(lambda), "\n")
print(round(cum_var[1:min(K+3, length(lambda))], 3))  # sanity check / scree

#Simulate from truncated representation
n_sim <- 10000
p <- length(beta_hat_0)

# xi_k ~ N(0, lambda_k) independently for k = 1,...,K
set.seed(234)
xi <- matrix(rnorm(n_sim * K), nrow = n_sim, ncol = K) %*% diag(sqrt(lambda[1:K]), K, K)

# Reconstruct simulated curves: Z(t) = sum_k xi_k * phi_k(t)
sim_draws_trunc <- xi %*% t(phi[, 1:K, drop = FALSE])   # n_sim x p

#Max-t statistic using ORIGINAL pointwise se_hat (keep CI width consistent with your pointwise CI)
max_t_sim_trunc <- apply(sim_draws_trunc, 1, function(row) max(abs(row / se_hat)))
q95_sim_trunc <- quantile(max_t_sim_trunc, 0.95)

CI_sim_lower_trunc <- beta_hat_0 - q95_sim_trunc * se_hat
CI_sim_upper_trunc <- beta_hat_0 + q95_sim_trunc * se_hat

all_sim_sig_mins1_trunc <- as.integer(CI_sim_lower_trunc * CI_sim_upper_trunc > 0)

ci <- data.frame(pair = paste0(round(beta_hat_0,2),"(",round(CI_lower,2),",",round(CI_upper,2),")"),
                 sim = paste0(round(beta_hat_0,2),"(",round(CI_sim_lower_trunc,2),",",round(CI_sim_upper_trunc,2),")"))

write.csv(ci,'../Output/vision_fosr_ci_weight_vision_vdist.csv')


# DRAW THE PLOT
# ==========================================
# STEP 3: Posterior Simulation (The Joint Matrix)
# ==========================================
beta_basis <- fit_pffr$coefficients 
Vb <- vcov(fit_pffr, unconditional = TRUE)

# Simulate 10,000 curves from the joint posterior
set.seed(123)
simulated_basis <- rmvn(10000, mu = beta_basis, V = Vb)   # Random Multivariate Normal.

# ==========================================
# STEP 4: Isolate Level 1 via lpmatrix
# ==========================================
# Generate identical dummy rows, varying ONLY the r11_vdistance2 level
dummy_ref  <- data.frame(r11_vdistance2 = factor("0", levels = c("0","1")), gender = anlz_sub$gender[1], race = anlz_sub$race[1], r11_age = 78,
                         r11_bmicat=factor("0", levels = c("0","1","2")),r11_eversmoke=0,
                         sleep_diff_r11=factor("0",levels = c("0","1")), slow_gait_r11=factor("0",levels = c("0","1")),
                         r11_num_cor=factor("0", levels = c("0","1","2")), r11_depr = 0,r11anxiety = 0, r11_cog = 1)

dummy_lvl1 <- data.frame(r11_vdistance2 = factor("1", levels = c("0","1")), gender = anlz_sub$gender[1], race = anlz_sub$race[1], r11_age = 78,
                         r11_bmicat=factor("0", levels = c("0","1","2")),r11_eversmoke=0,
                         sleep_diff_r11=factor("0",levels = c("0","1")), slow_gait_r11=factor("0",levels = c("0","1")),
                         r11_num_cor=factor("0", levels = c("0","1","2")), r11_depr = 0,r11anxiety = 0,  r11_cog = 1)

# Generate prediction matrices and subtract reference to isolate the differences
Xp_ref  <- predict(fit_pffr, newdata = dummy_ref,  type = "lpmatrix") # X matrix
Xp_lvl1 <- predict(fit_pffr, newdata = dummy_lvl1, type = "lpmatrix")

# ==========================================
# 1. Calculate the Absolute Predicted Curves
# ==========================================
# Multiply the simulated posterior by the un-subtracted design matrices
curves_abs_0 <- simulated_basis %*% t(Xp_ref)
curves_abs_1 <- simulated_basis %*% t(Xp_lvl1)

# Extract the mean absolute curve for each group
mean_abs_0 <- colMeans(curves_abs_0)
mean_abs_1 <- colMeans(curves_abs_1)

############################################################
# prepare for the plot -lvl 1
###########################################################

plot_data_lvl1 <- data.frame(
  Hour      = time_grid_hours,
  Est0 = mean_abs_0,
  Est1  = mean_abs_1
)
plot_sig_lvl1 <- data.frame(Hour = time_grid_hours,
                            pw_sig = all_pw_sig_mins1,
                            sim_sig = all_sim_sig_mins1_trunc)

box_plot_sig_lvl1 <- plot_sig_lvl1[plot_sig_lvl1$pw_sig == 1, ]
box_plot_sig_lvl1$pw_xmin <- box_plot_sig_lvl1$Hour - 0.25
box_plot_sig_lvl1$pw_xmax <- box_plot_sig_lvl1$Hour + 0.25
box_plot_sig_lvl1$pw_ymin <- -Inf
box_plot_sig_lvl1$pw_ymax <- Inf

# nothing significant
box_plot_sim_sig_lvl1 <- plot_sig_lvl1[plot_sig_lvl1$sim_sig == 1, ]
box_plot_sim_sig_lvl1$sim_xmin <- box_plot_sim_sig_lvl1$Hour - 0.25
box_plot_sim_sig_lvl1$sim_xmax <- box_plot_sim_sig_lvl1$Hour + 0.25
box_plot_sim_sig_lvl1$sim_ymin <- -Inf
box_plot_sim_sig_lvl1$sim_ymax <- Inf

# plot:
# Specify at what minutes you want x-axis labels
breaks <- c(0.5,4.5,8.5,12.5,16.5,20.5,24)  

# Corresponding labels
labels <- c("00:00-00:30", "04:00-04:30", "08:00-08:30",
            "12:00-12:30", "16:00-16:30",  "20:00-20:30", "23:30-24:00")


ggplot(plot_data_lvl1, aes(x = Hour)) +
  geom_rect(
    data = box_plot_sig_lvl1,
    aes(xmin = pw_xmin, xmax = pw_xmax, ymin = -Inf, ymax = Inf),
    inherit.aes = FALSE, fill = "lightgrey", alpha = 0.4
  ) +
  geom_rect(
    data = box_plot_sim_sig_lvl1,
    aes(xmin = sim_xmin, xmax = sim_xmax, ymin = -Inf, ymax = Inf),
    inherit.aes = FALSE, fill = "lightblue", alpha = 0.7
  ) +
  geom_line(aes(y = mean_abs_0),color = "#374e55", size = 2) +
  geom_line(aes(y = mean_abs_1),color = "#df8f44", size = 2) +
  labs(x = "Time of the Day", y = "Log(AC + 1)") +
  theme_bw() +
  theme(
    axis.title.x = element_text(size = 24),
    axis.title.y = element_text(size = 24),
    axis.text.x = element_text(size = 18,angle = 30, hjust = 0.8, vjust = 0.8),
    axis.text.y = element_text(size = 14)
  )+
  scale_x_continuous(breaks = breaks, labels = labels)

ggsave(
  filename = "../Output/vision_fosr_vdist_weight.tiff",   # desired filename
  plot = last_plot(),          # or your plot object
  width = 10,                   # width in inches
  height = 6,                  # height in inches
  dpi = 300,
  units = "in",
  device = "tiff"
)
