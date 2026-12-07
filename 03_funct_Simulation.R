# STAT 107 - Simulation functions
# Inputs: paired numeric data and number of repetitions.
# Outputs: observed estimate, simulated values, and p-value or 95% interval.

sim_cor_test <- function(x, y, n_sims) {
  if (!is.numeric(x) || !is.numeric(y) || length(x) != length(y))
    stop("x and y must be numeric vectors of equal length.")
  if (length(n_sims) != 1 || !is.numeric(n_sims) || !is.finite(n_sims) ||
      n_sims < 1 || n_sims %% 1 != 0)
    stop("n_sims must be a positive integer.")

  keep <- is.finite(x) & is.finite(y)
  x <- x[keep]
  y <- y[keep]
  if (length(x) < 3 || sd(x) == 0 || sd(y) == 0)
    stop("Not enough observations with variation.")

  observed_cor <- cor(x, y)
  simulated_correlations <- numeric(n_sims)
  for (i in seq_len(n_sims)) {
    simulated_correlations[i] <- cor(x, sample(y))
  }
  p_value <- (sum(abs(simulated_correlations) >= abs(observed_cor)) + 1) /
    (n_sims + 1)

  list(observed_cor = observed_cor,
       simulated_correlations = simulated_correlations,
       p_value = p_value,
       n_observations = length(x), n_sims = n_sims)
}

# Resample rows and estimate the slope for jobs_millions.
boot_slope <- function(df, n_boot) {
  cols <- c("poverty_pct", "jobs_millions")
  if (!is.data.frame(df) || !all(cols %in% names(df)))
    stop("df must contain poverty_pct and jobs_millions.")
  if (length(n_boot) != 1 || !is.numeric(n_boot) || !is.finite(n_boot) ||
      n_boot < 2 || n_boot %% 1 != 0)
    stop("n_boot must be an integer of at least 2.")

  d <- df[is.finite(df$poverty_pct) & is.finite(df$jobs_millions), cols]
  n <- nrow(d)
  if (n < 3 || sd(d$jobs_millions) == 0)
    stop("Not enough observations with variation.")

  observed_slope <- unname(coef(lm(poverty_pct ~ jobs_millions, data = d))[2])
  bootstrap_slopes <- rep(NA_real_, n_boot)
  for (i in seq_len(n_boot)) {
    sampled <- d[sample(n, n, replace = TRUE), , drop = FALSE]
    if (length(unique(sampled$jobs_millions)) < 2) next
    bootstrap_slopes[i] <- unname(coef(lm(poverty_pct ~ jobs_millions,
                                           data = sampled))[2])
  }
  valid <- bootstrap_slopes[is.finite(bootstrap_slopes)]
  if (length(valid) < 2) stop("Too few valid bootstrap samples.")
  ci_95 <- quantile(valid, c(0.025, 0.975))

  list(observed_slope = observed_slope,
       bootstrap_slopes = bootstrap_slopes,
       ci_95 = ci_95,
       ci_lower = unname(ci_95[1]), ci_upper = unname(ci_95[2]),
       n_observations = n, n_boot = n_boot, n_valid = length(valid))
}


