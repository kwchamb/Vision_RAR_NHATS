############################################################################
# Title: Visual function and circadian rest-activity rhythms in US 
#       older adults: The National Health and Aging Trends Study
#
#
# aim: functions used in analyses
#######################################################################################


#####################################################################################
# mod
# aim: perform svy-based linaer regresion for user-defined vision_var, rar_var, adjusting for user-defined covariates
# input: 1) vision_var: exposure of interest, here are categories based on visual function
#        2) rar_var: outcome of interest, here are continuous RAR metrics
#        3) covariates: formula of covariates, such as "age + gender"
# output: estimate of vision_var along with standard error, statistics and P value, 95% Confidence intervals
#         if the variable have more than 2 categories, it will provide overall Wald test
######################################################################################

mod <- function(vision_var, rar_var, design, 
                covariates) {
  
  # Build formula dynamically
  formula_str <- paste0(rar_var, " ~ ", vision_var, " + ", covariates)
  model_formula <- as.formula(formula_str)
  
  # Fit survey-weighted GLM
  model <- tryCatch({
    svyglm(model_formula, design = design)
  }, error = function(e) {
    warning(paste("Model failed for", vision_var, "~", rar_var, ":", e$message))
    return(NULL)
  })
  
  if (is.null(model)) return(NULL)
  
  model_summary <- summary(model)
  coef_table <- model_summary$coefficients
  
  # Identify term(s) corresponding to vision_var 
  # (handles both continuous and factor variables)
  vision_pattern <- paste0("^", vision_var)
  vision_terms <- rownames(coef_table)[grepl(vision_pattern, rownames(coef_table))]
  
  if (length(vision_terms) == 0) {
    warning(paste("No matching term found for:", vision_var))
    return(NULL)
  }
  
  # Overall wald test for vision_var
  # Tests whether all vision_var category coefficients are jointly equal to zero.
  overall_test <- tryCatch(
    survey::regTermTest(
      model,
      test.terms = as.formula(paste0("~", vision_var)),
      method = "Wald"
    ),
    error = function(e) {
      warning(paste(
        "Wald test failed for",
        vision_var, "~", rar_var, ":", e$message
      ))
      return(NULL)
    }
  )
  
  # Extract overall Wald P value/statistic
  overall_p <- if (!is.null(overall_test)) overall_test$p else NA_real_
  
  overall_wald <- if (!is.null(overall_test) &&
                      !is.null(overall_test$Ftest)) {
    overall_test$Ftest
  } else {
    NA_real_
  }
  
  overall_df <- if (!is.null(overall_test) &&
                    !is.null(overall_test$df)) {
    overall_test$df
  } else {
    NA_real_
  }
  
  
  # Get confidence intervals
  ci_all <- confint(model)
  
  # Extract results for each vision term (handles multi-level factors)
  results_list <- list()
  
  for (term in vision_terms) {
    results_list[[term]] <- data.frame(
      Vision_Variable = vision_var,
      RAR_Metric = rar_var,
      Term = term,
      Estimate = coef_table[term, "Estimate"],
      SE = coef_table[term, "Std. Error"],
      t_statistic = coef_table[term, "t value"],
      P_value = coef_table[term, "Pr(>|t|)"],
      Overall_wald_statistic = overall_wald,
      Overall_wald_df = overall_df,
      Overall_wald_P_value = overall_p,
      CI_lower_raw = ci_all[term, 1],
      CI_upper_raw = ci_all[term, 2],
      comb = paste0(round(as.numeric(coef_table[term, "Estimate"]),3)," (",round(ci_all[term, 1],3),",",round(ci_all[term, 2],3),")"),
      df_residual = summary(model)$df[2],  # residual df for t-distribution
      stringsAsFactors = FALSE
    )
  }
  
  result_df <- do.call(rbind, results_list)
  rownames(result_df) <- NULL
  
  return(result_df)
}

# eg.
#rst <- mod("v_loss","beta_log",nhats.dsgn,"gender + race +I(ns(r11_age,df=3)) + educ")


#####################################################################################
# mod_cont
# aim: perform svy-based linaer regresion for user-defined **continuous** vision_var, rar_var, adjusting for user-defined covariates
# input: 1) vision_var: exposure of interest, here are continuous visual function
#        2) rar_var: outcome of interest, here are continuous RAR metrics
#        3) covariates: formula of covariates, such as "age + gender"
# output: 
#         The LRT statistics and p value to test between linear and non-linear functional format
#         If the relationship follows linear, it outputs standardized estimate of vision_var 
#                                             along with standard error, statistics and P value, 
#                                             95% Confidence intervals
#         Otherwise, it will output the overall P value without any effect size
######################################################################################

mod_cont <- function(vision_var,
                     rar_var,
                     design,
                     covariates = NULL,
                     nonlinear_alpha = 0.05) {
  
  # Make bs() available within model formulas
  bs <- splines::bs
  
  # Helper functions
  make_formula <- function(outcome, rhs_terms) {
    rhs_terms <- rhs_terms[!is.na(rhs_terms) & nzchar(rhs_terms)]
    
    f <- as.formula(
      paste(outcome, "~", paste(rhs_terms, collapse = " + "))
    )
    
    environment(f) <- environment()
    f
  }
  
  fit_svyglm <- function(formula, design) {
    tryCatch(
      survey::svyglm(formula, design = design),
      error = function(e) {
        warning("Model failed: ", e$message)
        NULL
      }
    )
  }
  
  get_test_p <- function(test_object) {
    if (is.null(test_object) || is.null(test_object$p)) return(NA_real_)
    as.numeric(test_object$p)
  }
  
  get_test_statistic <- function(test_object) {
    if (is.null(test_object)) return(NA_real_)
    
    if (!is.null(test_object$chisq)) return(as.numeric(test_object$chisq))
    if (!is.null(test_object$Ftest)) return(as.numeric(test_object$Ftest))
    
    NA_real_
  }
  
  get_test_df <- function(test_object) {
    if (is.null(test_object) || is.null(test_object$df)) return(NA_real_)
    as.numeric(test_object$df)
  }
  
  vision_data <- design$variables[[vision_var]]
  
  # This function is only intended for continuous vision variables.
  if (!is.numeric(vision_data)) {
    stop(
      "'vision_var' must be continuous/numeric. ",
      "Categorical vision variables are not supported by this function."
    )
  }
  
  # Clean covariate input
  covariates <- covariates[!is.na(covariates) & nzchar(covariates)]
  
  
  # 1. Fit linear model
  
  
  linear_formula <- make_formula(
    rar_var,
    c(vision_var, covariates)
  )
  
  linear_model <- fit_svyglm(linear_formula, design)
  
  if (is.null(linear_model)) return(NULL)
  
  
  # 2. Fit flexible spline model
  #    bs(vision_var, df = 3)
  
  
  spline_term <- paste0("bs(", vision_var, ", df = 3)")
  
  spline_formula <- make_formula(
    rar_var,
    c(spline_term, covariates)
  )
  
  spline_model <- fit_svyglm(spline_formula, design)
  
  if (is.null(spline_model)) {
    warning(
      "Spline model failed. Returning linear-model results; ",
      "non-linearity could not be assessed."
    )
  }
  
  
  # 3. Likelihood-ratio test:
  #    spline model vs. linear model
  
  
  nonlinearity_test <- NULL
  
  if (!is.null(spline_model)) {
    nonlinearity_test <- tryCatch(
      anova(
        linear_model,
        spline_model,
        method = "LRT"
      ),
      error = function(e) {
        warning("Non-linearity likelihood-ratio test failed: ", e$message)
        NULL
      }
    )
  }
  
  nonlinearity_p <- get_test_p(nonlinearity_test)
  nonlinearity_statistic <- get_test_statistic(nonlinearity_test)
  nonlinearity_df <- get_test_df(nonlinearity_test)
  
  # Select spline model only when evidence of non-linearity exists
  use_spline <- !is.na(nonlinearity_p) &&
    nonlinearity_p < nonlinear_alpha
  
  ############################################
  # NON-LINEAR ASSOCIATION: spline results and total P value
  
  if (use_spline) {
    
    spline_summary <- summary(spline_model)
    coef_table <- spline_summary$coefficients
    ci_all <- confint(spline_model)
    
    # Overall/total P value for all spline basis terms jointly
    overall_spline_test <- survey::regTermTest(
      spline_model,
      test.terms = as.formula(
        paste0("~ bs(", vision_var, ", df = 3)")
      ),
      method = "Wald"
    )
    
    overall_p <- get_test_p(overall_spline_test)
    overall_statistic <- get_test_statistic(overall_spline_test)
    overall_df <- get_test_df(overall_spline_test)
    
    # Obtain rows corresponding to spline basis functions
    spline_pattern <- paste0("^bs\\(", vision_var)
    spline_terms <- rownames(coef_table)[
      grepl(spline_pattern, rownames(coef_table))
    ]
    
    if (length(spline_terms) == 0) {
      warning("Could not identify spline terms for ", vision_var)
      return(NULL)
    }
    
    statistic_col <- grep(
      "(t value|z value)$",
      colnames(coef_table),
      value = TRUE
    )[1]
    
    pvalue_col <- grep(
      "^Pr\\(",
      colnames(coef_table),
      value = TRUE
    )[1]
    
    result_df <- data.frame(
      Vision_Variable = vision_var,
      RAR_Metric = rar_var,
      Functional_Form = "Non-linear: bs(df = 3)",
      Term = vision_var,
      
      
      Estimate = NA_real_,
      SE = NA_real_,
      Statistic = NA_real_,
      P_value = NA_real_,
      
      CI_lower_raw = NA_real_,
      CI_upper_raw = NA_real_,
      
      # Overall association: all spline terms jointly
      Overall_wald_statistic = overall_statistic,
      Overall_wald_df = overall_df,
      Overall_wald_P_value = overall_p,
      
      # Evidence that spline fits better than a linear term
      Nonlinearity_LRT_statistic = nonlinearity_statistic,
      Nonlinearity_LRT_df = nonlinearity_df,
      Nonlinearity_LRT_P_value = nonlinearity_p,
      
      # Not directly interpretable for individual spline basis terms
      Raw_Estimate_per_Unit = NA_real_,
      Raw_CI_lower_per_Unit = NA_real_,
      Raw_CI_upper_per_Unit = NA_real_,
      
      comb = NA_real_,
      
      df_residual = spline_summary$df[2],
      stringsAsFactors = FALSE
    )
    
    
    return(result_df)
  }
  
  #
  # LINEAR ASSOCIATION: standardized effect per 1 SD increase
  #
  
  # Survey-weighted mean and SD of vision_var
  vision_mean <- tryCatch(
    as.numeric(
      survey::svymean(
        as.formula(paste0("~", vision_var)),
        design = design,
        na.rm = TRUE
      )
    ),
    error = function(e) {
      warning("Could not calculate survey-weighted mean: ", e$message)
      mean(vision_data, na.rm = TRUE)
    }
  )
  
  vision_sd <- tryCatch(
    sqrt(
      as.numeric(
        survey::svyvar(
          as.formula(paste0("~", vision_var)),
          design = design,
          na.rm = TRUE
        )
      )
    ),
    error = function(e) {
      warning("Could not calculate survey-weighted SD: ", e$message)
      NA_real_
    }
  )
  
  if (is.na(vision_sd) || vision_sd <= 0) {
    stop("Unable to calculate a valid standard deviation for ", vision_var)
  }
  
  # Add a standardized version of vision_var to a copy of the survey design
  std_vision_var <- paste0(vision_var, "_std")
  
  design_std <- design
  design_std$variables[[std_vision_var]] <-
    (design_std$variables[[vision_var]] - vision_mean) / vision_sd
  
  standardized_formula <- make_formula(
    rar_var,
    c(std_vision_var, covariates)
  )
  
  standardized_model <- fit_svyglm(
    standardized_formula,
    design_std
  )
  
  if (is.null(standardized_model)) return(NULL)
  
  linear_summary <- summary(linear_model)
  std_summary <- summary(standardized_model)
  
  linear_coef <- linear_summary$coefficients
  std_coef <- std_summary$coefficients
  
  linear_ci <- confint(linear_model)
  std_ci <- confint(standardized_model)
  
  statistic_col <- grep(
    "(t value|z value)$",
    colnames(std_coef),
    value = TRUE
  )[1]
  
  pvalue_col <- grep(
    "^Pr\\(",
    colnames(std_coef),
    value = TRUE
  )[1]
  
  # Total Wald P value for the linear vision variable : 
  linear_wald <- tryCatch(
    survey::regTermTest(
      linear_model,
      test.terms = as.formula(paste0("~", vision_var)),
      method = "Wald"
    ),
    error = function(e) {
      warning("Linear-model Wald test failed: ", e$message)
      NULL
    }
  )
  
  result_df <- data.frame(
    Vision_Variable = vision_var,
    RAR_Metric = rar_var,
    Functional_Form = "Linear",
    Term = std_vision_var,
    
    # Standardized association: outcome change per 1 SD increase
    Estimate = std_coef[std_vision_var, "Estimate"],
    SE = std_coef[std_vision_var, "Std. Error"],
    Statistic = std_coef[std_vision_var, statistic_col],
    P_value = std_coef[std_vision_var, pvalue_col],
    
    CI_lower_raw = std_ci[std_vision_var, 1],
    CI_upper_raw = std_ci[std_vision_var, 2],
    
    # Effect per one unit of the original vision variable
    Raw_Estimate_per_Unit = linear_coef[vision_var, "Estimate"],
    Raw_CI_lower_per_Unit = linear_ci[vision_var, 1],
    Raw_CI_upper_per_Unit = linear_ci[vision_var, 2],
    
    # Total P value for linear association
    Overall_wald_statistic = get_test_statistic(linear_wald),
    Overall_wald_df = get_test_df(linear_wald),
    Overall_wald_P_value = get_test_p(linear_wald),
    
    # Test of whether spline is preferable to a linear term
    Nonlinearity_LRT_statistic = nonlinearity_statistic,
    Nonlinearity_LRT_df = nonlinearity_df,
    Nonlinearity_LRT_P_value = nonlinearity_p,
    
    comb = paste0(
      round(std_coef[std_vision_var, "Estimate"], 3),
      " (",
      round(std_ci[std_vision_var, 1], 3),
      ", ",
      round(std_ci[std_vision_var, 2], 3),
      ")"
    ),
    
    df_residual = std_summary$df[2],
    stringsAsFactors = FALSE
  )
  
  return(result_df)
}

# eg
# rst <- mod_cont("r11cont_vdist","RA_log",nhats.dsgn,"gender + race +I(ns(r11_age,df=3)) + educ")

###########################################################################
# bh_correction
# aim: conduct Benjamini-Hochberg Correction for selected circadian RARs
# input: dataset which contains P value information of selected metrics
# output: the adjusted P value after correction
############################################################################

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