# Priya Bhatia | BDA400 | Assignment 5
# Requires rsi.R and sma.R. Handout full-series normalization.
stoch_rsi <- function(data, period, k_period, d_period) {
  rv <- rsi(data, period)
  for (p in list(k_period, d_period)) {
    if (length(p) != 1L || !is.numeric(p) || !is.finite(p) ||
        p < 1 || p != floor(p)) stop("Invalid smoothing period")
  }
  if (length(rv) < k_period ||
      length(rv) - k_period + 1L < d_period)
    stop("Insufficient data for smoothing periods")
  good <- is.finite(rv)
  normalized <- rep(NA_real_, length(rv))
  if (any(good)) {
    lo <- min(rv[good]); hi <- max(rv[good])
    # A constant RSI has no defined normalization range.
    if (hi > lo) normalized[good] <- (rv[good] - lo) / (hi - lo)
  }
  k_line <- sma(normalized, k_period)
  d_line <- sma(k_line, d_period)
  list(k_line = k_line, d_line = d_line)
}
