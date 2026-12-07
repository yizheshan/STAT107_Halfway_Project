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
