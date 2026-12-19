#不同初次下注比例可承受的下注次數、單次失敗機率、所需成功輪數
initial_money=float(input("輸入本金:"))
goal_money=float(input("輸入目標獲利(總額-本金後):"))
insuf_rate=float(input("輸入可接受的本金不足機率(%)"))/100
afford_risk=insuf_rate
winrate=0.5
import numpy as np
import math
firstBet_rates=np.arange(0.001,1.001,0.001)
maxloss=[]
riskrates=[]
goodrounds=[]
for firstBet_rate in firstBet_rates:
    firstBet=initial_money*firstBet_rate
    money=initial_money
    bet=firstBet
    count=0
    while money>=bet:
        money=money-bet
        count=count+1
        bet=bet*2
    maxloss.append(count)
    risko=(1-winrate)**(count)
    riskrates.append(risko)
    rou=math.ceil(goal_money/firstBet)
    goodrounds.append(rou)

#達成目標前，至少發生一次資金不足的累積機率，有1000個初始比例，模擬1000次尋找每個初始比例的成功率與本金不足機率
simulations=1000
maxbets=100000
risk_rates=[]
successrates=[]
unfinishrates=[]
for firstBet_rate in firstBet_rates:
    firstBet=initial_money*firstBet_rate
    insufficientcount = 0
    successcount = 0
    unfinishedcount = 0
    for sim in range(simulations):
        money=initial_money
        bet=firstBet
        bet_count=0
        while True:
            if money>=initial_money+goal_money:
                successcount=successcount+1
                break
            if money < bet:
                insufficientcount=insufficientcount+1
                break
            if bet_count>=maxbets:
                unfinishedcount=unfinishedcount+1
                break
            result=np.random.choice(["win","lose"],p=[winrate,1-winrate])
            bet_count=bet_count+1
            if result=="win":
                money=money+bet
                bet=firstBet
            else:
                money=money-bet
                bet=bet*2
    risk = insufficientcount / simulations
    success = successcount / simulations
    unfinished = unfinishedcount / simulations
    risk_rates.append(risk)
    successrates.append(success)
    unfinishrates.append(unfinished)

#篩選符合風險限制的比例
haharates = []
for i in range(len(firstBet_rates)):
    if risk_rates[i] <= afford_risk:
        haharates.append(i)
if len(haharates) == 0:
    print("沒找到符合風險限制的下注比例")
else:
    best = haharates[0]
    for i in haharates:
        if successrates[i]>successrates[best]:
            best=i
    print("模擬結果如下")
    print(f"最佳初始下注比例為{firstBet_rates[best]*100:.1f}%，初始下注金額為{initial_money * firstBet_rates[best]:.2f}")
    print(f"一輪可承受{maxloss[best]}次連續失敗，單次失敗機率為{riskrates[best]*100:.2f}%，需要成功{goodrounds[best]}輪")
    print(f"本金不足機率為{risk_rates[best]*100:.2f}%")
    print(f"達成目標機率為{successrates[best]*100:.2f}%")
