# Priya Bhatia | BDA400 | Assignment 5
linreg <- function(regressionSource, regressionLength,
                   regressionOffset) {
  data <- regressionSource
  if (!is.numeric(data) || !length(data) ||
      any(!is.finite(data))) stop("Use nonempty finite numeric data")
  pars <- c(regressionLength, regressionOffset)
  if (length(regressionLength) != 1L ||
      length(regressionOffset) != 1L || !is.numeric(pars) ||
      any(!is.finite(pars)) || any(pars != floor(pars)))
    stop("Length and offset must be scalar integers")
  n <- length(data)
  if (regressionLength < 2 || regressionLength > n)
    stop("regressionLength must be between 2 and data length")
  if (regressionOffset < 0 || regressionOffset >= regressionLength)
    stop("Offset must be nonnegative and below length")
  # Preserve the handout's exact subset formula.
  start_index <- max(1, n - regressionLength + regressionOffset)
  end_index <- min(n, n - regressionOffset)
  if (end_index - start_index + 1L < 2L)
    stop("The specified subset has fewer than two observations")
  y <- data[start_index:end_index]
  x <- seq_along(y)
  mx <- sum(x) / length(x)
  my <- sum(y) / length(y)
  slope <- sum((x - mx) * (y - my)) / sum((x - mx)^2)
  intercept <- my - slope * mx
  list(slope = slope, intercept = intercept,
       predicted_values = slope * x + intercept)
}
