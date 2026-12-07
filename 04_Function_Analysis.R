#Functions used in FinalReport for summaries anmd regression models.



#basic summary statistics for one numeric vector
#input: x, a numeric vector
#output: named vector with N mean sd min max
describe <- function(x) {
  c(N = length(x), Mean = mean(x), SD = sd(x), Min = min(x), Max = max(x))
}



# simple regression
#inputs : x(predictor) y(response), numeric vectors of equal length
#output: list with intercept, slope and r_squared

# #input x, y response output, a list that shows the regression line and Rsquared
simple_regression <- function(x, y) {
  r         <- cor(x, y)
  slope     <- r * sd(y) / sd(x)
  intercept <- mean(y) - slope * mean(x)
  r_squared <- r^2

  result <- list(intercept = intercept, slope = slope, r_squared = r_squared)
  return(result)
}

# lm and print: fits the model then prints its summary

lm_and_print <- function(formula, dat, title, show_plots = TRUE) {
  mod <- lm(formula, data = dat)
  print(summary(mod))
  if (show_plots) {
    par(mfrow = c(2, 2), oma = c(0, 0, 2, 0))
    plot(mod)
    mtext(title, side = 3, outer = TRUE)
    par(mfrow = c(1, 1))
  }
  return(mod)
}

# model_table
# inputs: models, a named list of lm objects. y, the response vector
# output: dataframe with R^2, adjusted  R^2 and slopes
model_table <- function(models, y) {
  n  <- length(y)
  r2 <- adj_r2 <- jobs_slope <- construction_slope <- rep(NA, length(models))
  for (i in 1:length(models)) {
    mod   <- models[[i]]
    coefs <- mod$coefficients
    p     <- length(coefs) - 1
    r2[i]     <- cor(predict(mod), y)^2
    adj_r2[i] <- 1 - (1 - r2[i]) * (n - 1) / (n - p - 1)
    if ("jobs" %in% names(coefs)) jobs_slope[i] <- coefs["jobs"]
    if ("construction" %in% names(coefs)) construction_slope[i] <- coefs["construction"]
  }
  data.frame(model = names(models), r_squared = r2, adj_r_squared = adj_r2,
             jobs_slope, construction_slope)
}

# cor_summary
# inputs: dat, a data frame with poverty, jobs, construction
# outputs: named vector with n and the three correlations
cor_summary <- function(dat) {
  c(n                    = nrow(dat),
    poverty_jobs         = cor(dat$poverty, dat$jobs),
    poverty_construction = cor(dat$poverty, dat$construction),
    jobs_construction    = cor(dat$jobs, dat$construction))
}
