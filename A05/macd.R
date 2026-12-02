# Priya Bhatia | BDA400 | Assignment 5
# Requires ema.R to be sourced first.
macd <- function(data, short_period, long_period, signal_period) {
  short_ema <- ema(data, short_period)
  long_ema <- ema(data, long_period)
  if (short_period >= long_period)
    stop("short_period must be less than long_period")
  macd_line <- short_ema - long_ema
  signal_line <- ema(macd_line, signal_period)
  list(macd_line = macd_line, signal_line = signal_line,
       histogram = macd_line - signal_line)
}
