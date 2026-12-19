#one time exper
initial_money <- 10000
winrate <- 0.5
betTimes <- 100
firstBet <- 100
result <- sample(c("win","lose"),size=betTimes,replace=T,prob=c(winrate,1-winrate))
#固定金額下注
money1 <- initial_money
fixM <- for (i in 1:betTimes) {
  if(money1<firstBet){
    insufficient <-T
    break}
  if (result[i] == "win") {money1 <- money1 + firstBet} 
  else {money1 <- money1 - firstBet}
}
#固定比例下注
money2 <- initial_money
betR <- 0.01
fixR <- for(i in 1:betTimes){
  if(money2<money2*betR){
    insufficient <-T
    break}
  if(result[i] == "win") {money2 <- money2+money2*betR}
  else {money2 <- money2-money2*betR}
}
#倍投法
money3 <- initial_money
currentBet <- firstBet
for(i in 1:betTimes){
  if(money3<currentBet){
    insufficient <-T
    break}
  if(result[i] == "win"){money3 <- money3 + currentBet
  currentBet <- firstBet} 
  else {money3 <- money3 - currentBet
  currentBet <- currentBet * 2}
}
#1000次模擬
initial_money <- 10000
winrate <- 0.5
betTimes <- 100
firstBet <- 100
finalmoney1 <- numeric(1000)
finalmoney2 <- numeric(1000)
finalmoney3 <- numeric(1000)
insufficient1 <- logical(1000)
insufficient2 <- logical(1000)
insufficient3 <- logical(1000)
for(sim in 1:1000){
  result <- sample(c("win","lose"),size=betTimes,replace=T,prob=c(winrate,1-winrate))
  money1 <- initial_money
  insufficient <- F
  for (i in 1:betTimes) {
    if(money1<firstBet){
      insufficient <-T
      break}
    if (result[i] == "win") {money1 <- money1 + firstBet} 
    else {money1 <- money1 - firstBet}
  }
  finalmoney1[sim] <- money1
  insufficient1[sim] <- insufficient
  money2 <- initial_money
  insufficient <- F
  betR <- 0.01
  for(i in 1:betTimes){
    if(money2<money2*betR){
      insufficient <-T
      break}
    if(result[i] == "win") {money2 <- money2+money2*betR}
    else {money2 <- money2-money2*betR}
  }
  finalmoney2[sim] <- money2
  insufficient2[sim] <- insufficient
  money3 <- initial_money
  insufficient <- F
  currentBet <- firstBet
  for(i in 1:betTimes){
    if(money3<currentBet){
      insufficient <-T
      break}
    if(result[i] == "win"){money3 <- money3 + currentBet
    currentBet <- firstBet} 
    else {money3 <- money3 - currentBet
    currentBet <- currentBet * 2}
  }
  finalmoney3[sim] <- money3
  insufficient3[sim] <- insufficient
  

}
#mean
mean(finalmoney1)
mean(finalmoney2)
mean(finalmoney3)
#winrate
mean(finalmoney1>initial_money)*100
mean(finalmoney2>initial_money)*100
mean(finalmoney3>initial_money)*100
#difference between then and now
mean(finalmoney1-initial_money)
mean(finalmoney2-initial_money)
mean(finalmoney3-initial_money)
#不族趴數
mean(insufficient1)*100
mean(insufficient2)*100
mean(insufficient3)*100
#凸顯倍投法分布
afk <- data.frame(固定金額 = finalmoney1,固定比例 = finalmoney2,倍投法 = finalmoney3)
?boxplot
par(mar = c(5, 5, 4, 2), las = 1)
boxplot(afk,col=c("lightblue", "lightgreen", "cyan"),xlab="策略",ylab="",main="三種策略的最終金額分布(以初始下注1%為例)")
abline(h = 10000, col = "darkred", lty = 2, lwd = 1.5)
d <- density(finalmoney3)
plot(d,main = "倍投法最終金額密度圖",xlab = "最終金額",ylab = "",col = "red")
polygon(d, col = "lightpink")
#不同趴樹模擬
initial_money <- 10000
winrate <- 0.5
betTimes <- 100
firstBet <- c(100,500,1000,2000)
betR <- c(0.01,0.05,0.1,0.2)
#地i種方法，地j種初始下注比例，地sim次模擬，設定空矩陣
f1 <- matrix(0, nrow=1000, ncol=4)
f2 <- matrix(0, nrow=1000, ncol=4)
f3 <- matrix(0, nrow=1000, ncol=4)
u1 <- matrix(FALSE, nrow=1000, ncol=4)
u2 <- matrix(FALSE, nrow=1000, ncol=4)
u3 <- matrix(FALSE, nrow=1000, ncol=4)
for(j in 1:4){
  for(sim in 1:1000){
    result <- sample(c("win","lose"),size=betTimes,replace=T,prob=c(winrate,1-winrate))
    money1 <- initial_money
    insufficient <- F
    for (i in 1:betTimes) {
      if(money1<firstBet[j]){
        insufficient <-T
        break}
      if (result[i] == "win") {money1 <- money1 + firstBet[j]} 
      else {money1 <- money1 - firstBet[j]}
    }
    f1[sim,j] <- money1
    u1[sim,j] <- insufficient
    money2 <- initial_money
    insufficient <- F
    for(i in 1:betTimes){
      if(money2<money2*betR[j]){
        insufficient <-T
        break}
      if(result[i] == "win") {money2 <- money2+money2*betR[j]}
      else {money2 <- money2-money2*betR[j]}
    }
    f2[sim,j] <- money2
    u2[sim,j] <- insufficient
    money3 <- initial_money
    insufficient <- F
    currentBet <- firstBet[j]
    for(i in 1:betTimes){
      if(money3<currentBet){
        insufficient <-T
        break}
      if(result[i] == "win"){money3 <- money3 + currentBet
      currentBet <- firstBet[j]} 
      else {money3 <- money3 - currentBet
      currentBet <- currentBet * 2}
    }
    f3[sim,j] <- money3
    u3[sim,j] <- insufficient
  }
}
colMeans(u1)
colMeans(u2)
colMeans(u3)
colMeans(f1>initial_money)
colMeans(f2>initial_money)
colMeans(f3>initial_money)
#insufficient prob graph
rate <- c(1,5,10,20)
noben <- data.frame(rate = rep(rate, 3),method = rep(c("固定金額","固定比例","倍投法"), each=4),probability = c(colMeans(u1),colMeans(u2),colMeans(u3)))
library(ggplot2)
ggplot(noben, aes(x=rate, y=probability,color=method, group=method)) +
  geom_line() +
  geom_point() +
  scale_y_continuous(labels=scales::percent) +
  labs(title="不同初始下注比例的本金不足機率",x="初始下注比例 (%)",y="機率",color="下注策略") +
  theme_minimal()+scale_x_continuous(breaks=c(1,5,10,20),labels=c("1%","5%","10%","20%"))
winpa <- data.frame(rate = rep(rate, 3),method = rep(c("固定金額","固定比例","倍投法"), each=4),probability = c(colMeans(f1 > initial_money),colMeans(f2 > initial_money),colMeans(f3 > initial_money)))
ggplot(winpa, aes(x=rate, y=probability,color=method, group=method)) +
  geom_line() +
  geom_point() +
  scale_y_continuous(labels=scales::percent) +
  labs(title="不同初始下注比例的獲利機率",x="初始下注比例 (%)",y="機率",color="下注策略") +
  theme_minimal()+scale_x_continuous(breaks=c(1,5,10,20),labels=c("1%","5%","10%","20%"))
df_box <- data.frame(
  rate = rep(rep(c("1%", "5%", "10%", "20%"), each=1000), 3),
  method = rep(c("固定金額", "固定比例", "倍投法"), each=4000),
  money = c(as.vector(f1), as.vector(f2), as.vector(f3))
)
ggplot(df_box, aes(x=rate, y=money, fill=method)) +
  geom_boxplot(position="dodge") +
  scale_y_log10()+
  labs(
    title="不同下注策略的最終本金分布",
    x="初始下注比例",
    y="最終本金",
    fill="下注策略"
  ) +
  theme_minimal()
library(ggplot2)
library(scales)

df_box <- data.frame(
  rate = rep(rep(c("1%", "5%", "10%", "20%"), each = 1000), 3),
  method = rep(c("固定金額", "固定比例", "倍投法"), each = 4000),
  money = c(as.vector(f1), as.vector(f2), as.vector(f3))
)
#ai調整作圖
df_box$rate <- factor(df_box$rate, levels = c("1%", "5%", "10%", "20%"))

df_box$method <- factor(df_box$method, levels = c("固定金額", "固定比例", "倍投法"))

init_money <- 10000 
ggplot(df_box, aes(x = rate, y = money, fill = method)) +
  geom_hline(yintercept = init_money, linetype = "dashed", color = "gray45", linewidth = 0.7) +

  geom_boxplot(
    position = position_dodge(width = 0.75),
    width = 0.55,
    linewidth = 0.5,
    outlier.size = 1.2,
    outlier.alpha = 0.5
  ) +
  scale_y_log10(
    breaks = c(1, 10, 100, 1000, 10000, 100000),
    labels = comma
  ) +
  scale_fill_manual(values = c(
    "固定金額" = "#59A14F",
    "固定比例" = "#F28E2B",
    "倍投法"   = "#4E79A7"
  )) +
  
  labs(
    title = "不同下注策略的最終本金分布",
    x = "初始下注比例",
    y = "最終本金",
    fill = "下注策略"
  ) +
  
  theme_minimal(base_size = 12.5) +
  theme(
    plot.title = element_text(face = "bold", size = 15, margin = margin(b = 4)),
    plot.subtitle = element_text(color = "gray40", size = 10.5, margin = margin(b = 12)),
    panel.grid.minor = element_blank(),
    axis.text = element_text(color = "gray20")
  )