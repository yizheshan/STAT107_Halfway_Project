#Functions used in FinalReport for summaries anmd regression models.



#basic summary statistics for one numeric vector
#input: x, a numeric vector
#output: named vector with N mean sd min max
# describe <- function(x) {
#   c(N = length(x), Mean = mean(x), SD = sd(x), Min = min(x), Max = max(x))
# }



# simple regression
#inputs : x(predictor) y(response), numeric vectors of equal length
#output: list with intercept, slope and r_squared

# #input x, y response output, a list that shows the regression line and Rsquared
# simple_regression <- function(x, y) {
#   r         <- cor(x, y)
#   slope     <- r * sd(y) / sd(x)
#   intercept <- mean(y) - slope * mean(x)
#   r_squared <- r^2
#   
#   result <- list(intercept = intercept, slope = slope, r_squared = r_squared)
#   return(result)
# }

