# 倍投法穩贏嗎？ — 有限本金下的風險評估與固定策略比較

**國立政治大學 統計軟體應用 115・第 11 組（StatSoft115 / G11）**  
作者：統計三 童亦圻  
專題網頁：[infostat.nccu.edu.tw/StatSoft115/11/](https://infostat.nccu.edu.tw/StatSoft115/11/)  
Repository：[113304030-lab/risk-analysis-project](https://github.com/113304030-lab/risk-analysis-project.git)

---

## 一、專案簡介

本研究探討有限本金下「倍投法（Martingale）」的風險，並與「固定金額法」及「固定比例法」進行比較：
1. **R 語言 (`策略分析.R`)**：在相同勝負結果、賠率 1:1 的獨立模擬下（各模擬 1,000 次），比較三種策略於不同初始下注比例（1%, 5%, 10%, 20%）的最終本金分布、雙峰特性、本金不足機率與獲利機率。
2. **Python (`sim.py`)**：建立蒙地卡羅風險模擬器，依使用者輸入的「初始本金」、「目標獲利」與「可接受的本金不足機率」，在 `0.1% ~ 100.0%` 範圍內搜尋符合風險限制且達標機率最高的初始下注比例。

---

## 二、檔案結構說明

```text
risk-analysis-project/
├── 策略分析.R                # R 語言三種策略模擬與 ggplot2 繪圖程式
├── sim.py                    # Python 倍投法風險模擬器（CLI 互動式）
├── index.htm                 # 專題成果展示網頁（含瀏覽器版即時模擬器）
├── G11_manifest.csv          # 專題檔案與資源清單
├── README.md                 # 本重現性說明文件與驗收紀錄
└── G11/
    └── assets/               # R 語言產出之 5 張主要圖表
        ├── 三種策略分布圖.png
        ├── 倍投法金額密度圖.png
        ├── 不同下注策略的最終本金分布.png
        ├── 不同初始下注比例的本金不足機率折線圖.png
        └── 不同初始下注比例的獲利機率折線圖.png
```

---

## 三、環境需求與套件安裝

詳細套件版本請參考雲端紀錄檔：
- **R 套件版本紀錄**：[檢視連結](https://1drv.ms/u/c/af6aa59cf98abf5a/IQCXSmjlFZ1VSJuOdgfPp2ZtAZcrxr3ZXExPDbeTGu8jqFQ?e=dsVVPb)
- **Python 套件版本紀錄**：[檢視連結](https://1drv.ms/t/c/af6aa59cf98abf5a/IQAcym0nn8ZHT4TNPWJPip0SAdrOxNZni1uJrX9qc0ghigo?e=0sdpe7)

### 1. R 環境
建議使用 R 4.x 以上版本，並安裝以下套件：
```r
install.packages(c("ggplot2", "scales"))
```

### 2. Python 環境
建議使用 Python 3.9 以上版本，並安裝 `numpy`（`math` 為內建模組）：
```bash
pip install numpy
```

---

## 四、快速重現主要結果（Step-by-Step）

### 步驟 1：取得專案程式碼
```bash
git clone https://github.com/113304030-lab/risk-analysis-project.git
cd risk-analysis-project
```

### 步驟 2：重現 R 策略分析與 5 張主要圖表
開啟 RStudio 執行 `策略分析.R`，或在終端機執行：
```bash
Rscript 策略分析.R
```
**預期產出與觀察重點：**
- `三種策略分布圖.png`：初始下注 1% 下，倍投法全距與中位數皆高於另外兩種策略。
- `倍投法金額密度圖.png`：呈現明顯**雙峰分布**（兩極化現象）。
- `不同初始下注比例的本金不足機率折線圖.png`：固定比例為 0%；固定金額隨比例上升；倍投法在 1% 即有顯著破產風險。
- `不同初始下注比例的獲利機率折線圖.png`：倍投法在 1% 時獲利機率最高，提高至 5% 以上後大幅下滑。
- `不同下注策略的最終本金分布.png`：X 軸依序為 `1%, 5%, 10%, 20%`，Y 軸為對數刻度且以千分位顯示（1, 10, 100, 1,000, 10,000, 100,000）。

> **小提醒**：由於程式未固定隨機種子，每次重跑的數值會有小幅度蒙地卡羅隨機波動，但整體分布趨勢一致。

### 步驟 3：重現 Python 倍投法風險模擬器 (`sim.py`)
在終端機執行：
```bash
python sim.py
```
依照提示輸入以下測試案例：

#### 測試案例 A：預設情境（勝率 = 50%，於程式第 6 行 `winrate=0.5`）
- 輸入本金：`10000`
- 輸入目標獲利：`1000`
- 輸入可接受的本金不足機率(%)：`10`
- **預期輸出（允許些微隨機誤差）：**
  - 最佳初始下注比例約為 `0.7%`（初始下注金額 `$70.00`）
  - 一輪可承受 `7` 次連續失敗，單次失敗機率 `0.39%`，需成功 `15` 輪
  - 本金不足機率約 `9.90%`、達成目標機率約 `90.10%`

#### 測試案例 B：極端值驗證（勝率 = 100%）
將 `sim.py` 第 6 行修改為 `winrate=1` 後執行：
- 輸入本金：`10000` / 目標獲利：`3000` / 可接受風險：`0`
- **預期輸出：** 本金不足機率 `0.00%`、達成目標機率 `100.00%`

#### 測試案例 C：極端值驗證（勝率 = 0%）
將 `sim.py` 第 6 行修改為 `winrate=0` 後執行：
- 輸入本金：`10000` / 目標獲利：`3000` / 可接受風險：`100`
- **預期輸出：** 本金不足機率 `100.00%`、達成目標機率 `0.00%`

---

## 五、相關文件連結

- [專題書面報告 (`倍投法.docx`)](https://1drv.ms/w/c/af6aa59cf98abf5a/IQCItgS70liEToKt9Roid6lAAVHEl_ExJXCKOhlZYCYoaeQ?e=wyi3jQ)
- [專題簡報 (PPTX)](https://1drv.ms/p/c/af6aa59cf98abf5a/IQAcrXuBb01NSYjig9r0EXEBATX51qaqbS9OwnE0bZ87AFQ?e=WsxAOt) ｜ [PDF](https://1drv.ms/b/c/af6aa59cf98abf5a/IQCnK8AMAD0cS4SO2Tbvy2LYARWpzLGXc-BYYSrKZQSr6ug?e=jUMGPX)
- [專題展示影片](https://1drv.ms/v/c/af6aa59cf98abf5a/IQDhd9FhqasKQ5kRjphQ7uUCATN9ETGAvruTmMGttvhZyl0?e=YEb6Bx) ｜ [字幕檔](https://1drv.ms/u/c/af6aa59cf98abf5a/IQAI5AiqeYKiRZDW7Xu2UJrzAUoDk5IgAbetCu8E9SZBCno?e=lXJGvV) ｜ [文字稿](https://1drv.ms/w/c/af6aa59cf98abf5a/IQAfiuE-Tlh0RrArs63tWmxVAUReK7-CliIh7l3fg7ans-U?e=tsTHv9)
- [資料字典](https://1drv.ms/w/c/af6aa59cf98abf5a/IQBvdZCojIknSoOXQLwnp3AlAXoPQfVSyO5BzxfaC-Ju1Lk?e=lsb2ii) ｜ [原始提案](https://1drv.ms/w/c/af6aa59cf98abf5a/IQAAlG_-2_MeTZBkh6nlp3kdAabNjXG49-A3Usv8PJy746M?e=gwt0WL)
- [AI 協作使用紀錄 (`Ai使用.docx`)](https://1drv.ms/w/c/af6aa59cf98abf5a/IQCkWW9eiTj4S6ra2PQ1TdE-AVDFBS4GL-Rcwtf2PFAGS7k?e=WkaqoF)
- [來源與授權限制](https://1drv.ms/w/c/af6aa59cf98abf5a/IQCtbIPzeaxpRJSurbOdC-i9AbtoYicKSD7t01N0ISlXXEw?e=LNp9UT)

---

