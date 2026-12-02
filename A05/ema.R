# Priya Bhatia | BDA400 | Assignment 5
ema <- function(data, period) {
  if (!is.numeric(data) || !length(data) ||
      any(!is.finite(data))) stop("Use nonempty finite numeric data")
  if (length(period) != 1L || !is.numeric(period) ||
      !is.finite(period) || period < 1 || period != floor(period))
    stop("period must be a positive integer")
  multiplier <- 2 / (period + 1)
  out <- numeric(length(data))
  out[1] <- data[1]
  if (length(data) > 1L) for (i in 2:length(data))
    out[i] <- (data[i] - out[i - 1L]) * multiplier + out[i - 1L]
  out
}
