# Priya Bhatia | BDA400 | Assignment 5
rsi <- function(data, period) {
  if (!is.numeric(data) || !length(data) ||
      any(!is.finite(data))) stop("Use nonempty finite numeric data")
  if (length(period) != 1L || !is.numeric(period) ||
      !is.finite(period) || period < 1 || period != floor(period))
    stop("period must be a positive integer")
  n <- length(data)
  out <- rep(NA_real_, n)
  if (n <= period) return(out)
  changes <- diff(data)
  gains <- pmax(changes, 0)
  losses <- pmax(-changes, 0)
  avg_gain <- sum(gains[seq_len(period)]) / period
  avg_loss <- sum(losses[seq_len(period)]) / period
  value <- function(g, l) {
    if (g == 0 && l == 0) return(50)
    if (l == 0) return(100)
    100 - 100 / (1 + g / l)
  }
  # First RSI uses the seeded averages once.
  out[period + 1L] <- value(avg_gain, avg_loss)
  if (n > period + 1L) for (i in (period + 2L):n) {
    avg_gain <- (avg_gain * (period - 1) + gains[i - 1L]) / period
    avg_loss <- (avg_loss * (period - 1) + losses[i - 1L]) / period
    out[i] <- value(avg_gain, avg_loss)
  }
  out
}
