# Priya Bhatia | BDA400 | Assignment 5
sma <- function(data, period) {
  # NA is allowed for aligned warm-up windows.
  if (!is.numeric(data) || !length(data) || any(is.infinite(data)))
    stop("Use nonempty numeric data without infinities")
  if (length(period) != 1L || !is.numeric(period) ||
      !is.finite(period) || period < 1 || period != floor(period))
    stop("period must be a positive integer")
  if (length(data) < period) stop("Data length is below period")
  out <- numeric(length(data) - period + 1L)
  for (i in seq_along(out)) {
    w <- data[i:(i + period - 1L)]
    out[i] <- if (anyNA(w)) NA_real_ else sum(w) / period
  }
  out
}
