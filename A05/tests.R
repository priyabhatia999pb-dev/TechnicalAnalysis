source("load_all.R")
count <- 0L
check <- function(label, actual, expected) {
  if (!isTRUE(all.equal(actual, expected, tolerance = 1e-9)))
    stop("FAILED: ", label)
  count <<- count + 1L
  cat("PASS", label, "\n")
}
error_check <- function(label, expression) {
  check(label, inherits(tryCatch({force(expression); NULL},
    error = function(e) e), "error"), TRUE)
}
check("SMA known windows", sma(1:5,3), c(2,3,4))
check("SMA period one", sma(1:3,1), c(1,2,3))
check("SMA missing window", sma(c(1,NA,3,4),2), c(NA,NA,3.5))
error_check("SMA insufficient", sma(1:2,3))
error_check("SMA invalid period", sma(1:4,1.5))
check("EMA recurrence", ema(c(10,12,14),3), c(10,11,12.5))
check("EMA singleton", ema(8,20), 8)
error_check("EMA missing input", ema(c(1,NA),2))
m <- macd(c(1,2,3),2,3,2)
check("MACD line",m$macd_line,c(0,1/6,11/36))
check("MACD signal",m$signal_line,c(0,1/9,13/54))
check("MACD histogram",m$histogram,c(0,1/18,7/108))
error_check("MACD period order",macd(1:5,4,2,2))
check("Population deviation", stdev(c(2,4,4,4,5,5,7,9)),2)
check("Constant deviation", stdev(rep(5,4)),0)
check("Singleton deviation", stdev(7),0)
error_check("Deviation empty",stdev(numeric()))
lr <- linreg(c(2,4,6,8,10),3,0)
check("Regression slope",lr$slope,2)
check("Regression intercept",lr$intercept,2)
check("Regression literal subset",lr$predicted_values,c(4,6,8,10))
check("Regression offset",linreg(1:8,5,1)$predicted_values,4:7)
error_check("Regression excessive length",linreg(1:5,6,0))
error_check("Regression invalid subset",linreg(1:5,3,2))
check("RSI seed and Wilder update",rsi(c(1,2,3,2,4),3),
      c(NA,NA,NA,200/3,250/3))
check("RSI increasing",tail(rsi(1:8,3),1),100)
check("RSI falling",tail(rsi(8:1,3),1),0)
check("RSI flat",tail(rsi(rep(5,8),3),1),50)
check("RSI short input",rsi(1:3,3),rep(NA_real_,3))
s <- stoch_rsi(c(1,2,3,2,4),3,1,1)
check("StochRSI K normalization",s$k_line,c(NA,NA,NA,0,1))
check("StochRSI D",s$d_line,s$k_line)
check("StochRSI zero range",stoch_rsi(1:8,3,2,2)$k_line,
      rep(NA_real_,7))
error_check("StochRSI smoothing length",stoch_rsi(1:3,2,4,2))
a <- c(1,2,3,2,1); b <- rep(2,5)
check("Crossover directions",crossover(a,b),
      c("None","None","Up","None","Down"))
check("Crossunder strings",crossunder(a,b),
      c("None","False","False","False","True"))
check("Crossover singleton",crossover(1,2),"None")
check("Crossunder empty",crossunder(numeric(),numeric()),character())
check("Crossover missing values",crossover(c(NA,2,3),c(1,1,1)),
      rep("None",3))
error_check("Unequal crossing arrays",crossover(1:3,1:2))
error_check("Crossunder infinity",crossunder(c(1,Inf),c(2,3)))
cat("TOTAL:",count,"checks passed\n")
