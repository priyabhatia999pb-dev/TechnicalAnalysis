# Priya Bhatia | BDA400 | Assignment 5
stdev <- function(data) {
  if (!is.numeric(data) || !length(data) ||
      any(!is.finite(data))) stop("Use nonempty finite numeric data")
  mean_value <- sum(data) / length(data)
  differences <- data - mean_value
  variance <- sum(differences * differences) / length(data)
  sqrt(variance) # Population denominator n, as specified.
}
