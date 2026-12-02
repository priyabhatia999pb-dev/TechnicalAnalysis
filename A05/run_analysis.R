source("load_all.R")
dir.create("outputs", showWarnings=FALSE)
stocks <- list()
summary_rows <- list()
for (symbol in c("AAPL","MSFT","JPM")) {
  df <- read.csv(file.path("data",paste0(symbol,".csv")))
  df$Date <- as.Date(df$Date)
  df <- df[order(df$Date),]
  stopifnot(!anyDuplicated(df$Date), all(is.finite(df$Close)))
  stocks[[symbol]] <- df
  p <- df$Close
  df$SMA20 <- c(rep(NA_real_,19),sma(p,20))
  df$EMA12 <- ema(p,12); df$EMA26 <- ema(p,26)
  m <- macd(p,12,26,9)
  df$MACD <- m$macd_line; df$Signal <- m$signal_line
  df$Histogram <- m$histogram; df$RSI14 <- rsi(p,14)
  sr <- stoch_rsi(p,14,3,3)
  df$StochK <- c(rep(NA_real_,2),sr$k_line)
  df$StochD <- c(rep(NA_real_,4),sr$d_line)
  df$Cross <- crossover(df$MACD,df$Signal)
  df$Crossunder <- crossunder(df$MACD,df$Signal)
  # Rules use only causal indicators, evaluated after the close.
  df$Trade <- "HOLD"
  df$Trade[df$Cross == "Up" & !is.na(df$RSI14) &
           df$RSI14 < 70 & p > df$SMA20] <- "BUY"
  df$Trade[df$Crossunder == "True" |
           (!is.na(df$RSI14) & df$RSI14 > 70)] <- "SELL"
  # Period filter and daily Close data-source selection.
  filtered <- df[df$Date >= as.Date("2025-04-01") &
                 df$Date <= as.Date("2025-06-30"),]
  write.csv(df,file.path("outputs",paste0(symbol,"_indicators.csv")),
            row.names=FALSE)
  write.csv(filtered,file.path("outputs",paste0(symbol,"_Q2.csv")),
            row.names=FALSE)
  lr <- linreg(p,20,0)
  summary_rows[[symbol]] <- data.frame(Symbol=symbol,Rows=nrow(df),
    Close=tail(p,1),SMA20=tail(df$SMA20,1),
    EMA12=tail(df$EMA12,1),MACD=tail(df$MACD,1),
    Signal=tail(df$Signal,1),RSI14=tail(df$RSI14,1),
    Population_SD=stdev(p),Regression_slope=lr$slope,
    Buy_signals=sum(df$Trade=="BUY"),Sell_signals=sum(df$Trade=="SELL"))
  png(file.path("outputs",paste0(symbol,"_chart.png")),
      width=1400,height=950,res=150)
  par(mfrow=c(2,1),mar=c(4,4,3,1))
  plot(df$Date,p,type="l",col="#163c55",lwd=2,
       xlab="Date",ylab="USD",main=paste(symbol,"- Close and SMA20"))
  lines(df$Date,df$SMA20,col="#bd6429",lwd=2)
  legend("topleft",c("Close","SMA20"),col=c("#163c55","#bd6429"),
         lty=1,bty="n")
  plot(df$Date,df$RSI14,type="l",col="#163c55",lwd=2,
       ylim=c(0,100),xlab="Date",ylab="RSI14",main="Wilder RSI")
  abline(h=c(30,70),lty=2,col="#bd6429")
  dev.off()
}
summary <- do.call(rbind,summary_rows)
write.csv(summary,"outputs/summary.csv",row.names=FALSE)
print(summary,row.names=FALSE)
# Cross-sectional filter at the common final date.
selected <- summary[summary$Close > summary$SMA20 &
                    summary$RSI14 < 70, "Symbol"]
cat("Final Close > SMA20 and RSI14 < 70:",paste(selected,collapse=", "),"\n")
capture.output(sessionInfo(),file="outputs/sessionInfo.txt")
