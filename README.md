<p align="center">
  <img src="assets/banner.svg" alt="Promotion Impact on Consumer Spending" width="100%"/>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/SAS-Analysis-00D4C8?style=flat-square&logo=sas&logoColor=white"/>
  <img src="https://img.shields.io/badge/PROC_REG-OLS_Regression-00D4C8?style=flat-square"/>
  <img src="https://img.shields.io/badge/Elasticity-Pricing_Analytics-00D4C8?style=flat-square"/>
  <img src="https://img.shields.io/badge/License-MIT-F5F5F0?style=flat-square"/>
</p>

---

An apparel retailer ran discounts, promo codes, and shipping offers on 43% of all transactions -- convinced these promotions were driving revenue. Eight regression models and a full elasticity analysis say otherwise. Purchase amount is almost perfectly inelastic to every promotional lever the brand uses. **The full model explains less than 1% of spending variation (R² = 0.0061), and not a single promotion variable is statistically significant.** The only variable that slightly moves purchase amount is review rating. The retailer isn't buying revenue growth with these promotions -- it's buying margin erosion.

> Full report: [Project-Report.pdf](docs/Project-Report.pdf)

---

<table width="100%">
<tr>
<td align="center" width="25%" valign="top">
<h1>3,900</h1>
<hr>
transactions analyzed
</td>
<td align="center" width="25%" valign="top">
<h1>8</h1>
<hr>
incremental regression models
</td>
<td align="center" width="25%" valign="top">
<h1>R² < 1%</h1>
<hr>
promotions explain almost nothing
</td>
<td align="center" width="25%" valign="top">
<h1>~0</h1>
<hr>
promotion elasticity across all levers
</td>
</tr>
</table>

---

## Contents

| **Section** | **What you'll find** |
|---|---|
| [Project snapshot](#project-snapshot) | Quick-glance specs |
| [The problem](#the-problem) | Why the retailer's promotion strategy needed scrutiny |
| [Data](#data) | 3,900 transactions, 10+ variables |
| [Analysis](#analysis) | 8 incremental models + 2 consolidated models + elasticity |
| [Key findings](#key-findings) | What actually drives (and doesn't drive) purchase amount |
| [Recommendations](#recommendations) | What the retailer should do differently |
| [Reproduce it](#reproduce-it) | SAS setup and execution |

---

## Project snapshot

| **Domain** | Retail marketing, promotion effectiveness |
|---|---|
| **Context** | Quantitative marketing analysis for a U.S. apparel retailer |
| **Course** | MAX 526 -- Quantitative Models for Marketing, Illinois Institute of Technology |
| **Tools** | SAS (PROC REG, PROC MEANS, PROC FREQ, PROC TABULATE) |
| **Methods** | OLS regression (incremental + consolidated), elasticity analysis |
| **Dataset** | 3,900 transactions, 22 variables after dummy encoding |

---

## The problem

An online U.S. apparel and accessories retailer relies heavily on seasonal campaigns featuring discounts, promo codes, and shipping offers to drive sales. Management believed these promotions were increasing purchase value and attracting higher-spending customers. But margins were shrinking, and nobody had tested whether the promotions were actually moving the revenue needle or just eroding profit.

The company ran promotions on 43% of all transactions. Promo codes, free shipping, express shipping upgrades, and subscriber discounts were all deployed simultaneously -- with no measurement of which (if any) were producing incremental revenue.

| **Problem** | **Scale** |
|---|---|
| Promotions on 43% of transactions | Nearly half of all sales carry a promotional cost |
| No measurement of promotion lift | Zero attribution of incremental revenue to specific tactics |
| Margin erosion | Discounts applied without evidence they increase basket size |
| Undifferentiated targeting | Same promotions across all customer segments |

Three managerial questions drove the analysis: Do promotions actually increase purchase amount? Which customer segments respond most? And are promotions generating incremental revenue or simply attracting deal-seekers who would have spent the same amount anyway?

---

## Data

The dataset contains **3,900 anonymized retail transactions** from an online U.S. apparel and accessories retailer. Each row represents a single purchase.

**Purchase variables** -- Purchase Amount (USD), Category (Clothing, Footwear, Outerwear, Accessories), Season (Fall, Winter, Spring, Summer).

**Promotional variables** -- Discount Applied (Yes/No), Promo Code Used (Yes/No), Shipping Type (Standard, Express, Free, 2-Day, Next Day Air, Store Pickup), Subscription Status (Yes/No).

**Customer variables** -- Age, Gender, Previous Purchases (count), Frequency of Purchases (Weekly to Annually), Review Rating (1--5).

**Baseline descriptive stats:**

| **Metric** | **Value** |
|---|---|
| Average purchase amount | $59.76 |
| Promo code usage rate | 43% |
| Subscriber rate | 27% |
| Average age | 44 years |
| Male share | 68% |

The dataset is included in the [data/](data/) folder.

---

## Analysis

```mermaid
flowchart LR
    A["3,900 transactions"] --> B["Dummy encoding"]
    B --> C["8 incremental models"]
    C --> D["2 consolidated models"]
    D --> E["Elasticity calculations"]
    E --> F["Promotion impact = ~zero"]
```

**Two approaches, same conclusion:**

<table width="100%">
<tr>
<td align="center" width="50%" valign="top">
<h3>Approach 1: Incremental models</h3>
<hr>
Eight OLS regressions, each adding a new block of predictors -- Promotions, Shipping, Subscription, Demographics, Category/Season, Behavioral, Review Rating<br><br><b>Tests:</b> How does explanatory power change as variables are added?
</td>
<td align="center" width="50%" valign="top">
<h3>Approach 2: Consolidated models</h3>
<hr>
Promotion-Only model (promo codes, shipping, subscription) vs Non-Promotion model (demographics, category, season, behavior)<br><br><b>Tests:</b> Do promotions or customer characteristics explain more?
</td>
</tr>
</table>

**Incremental model progression:**

<table width="100%">
<tr>
<th align="left" width="10%">Model</th>
<th align="left" width="55%">Variables added</th>
<th align="center" width="15%">R²</th>
<th align="center" width="20%">Significant predictors</th>
</tr>
<tr><td>M1</td><td>Discount only</td><td align="center">0.0001</td><td align="center">None</td></tr>
<tr><td>M2</td><td>Promo Code</td><td align="center">0.0002</td><td align="center">None</td></tr>
<tr><td>M3</td><td>+ Shipping Type (5 dummies)</td><td align="center">0.0008</td><td align="center">None</td></tr>
<tr><td>M4</td><td>+ Subscription</td><td align="center">0.0009</td><td align="center">None</td></tr>
<tr><td>M5</td><td>+ Age, Gender</td><td align="center">0.0010</td><td align="center">None</td></tr>
<tr><td>M6</td><td>+ Category, Season</td><td align="center">0.0040</td><td align="center">Spring, Summer</td></tr>
<tr><td>M7</td><td>+ Frequency, Previous Purchases</td><td align="center">0.0044</td><td align="center">Spring, Summer</td></tr>
<tr><td><b>M8</b></td><td><b>+ Review Rating (full model)</b></td><td align="center"><b>0.0061</b></td><td align="center"><b>Spring, Summer, Review Rating</b></td></tr>
</table>

Eight models, and the best one explains 0.61% of variance. Promotional variables contribute almost nothing -- M1 through M4 collectively add 0.09 percentage points to R².

**Consolidated model comparison:**

| **Model** | **R²** | **Significant variables** |
|---|---|---|
| Promotion-Only (promo code, shipping, subscription) | 0.0018 | None |
| Non-Promotion (demographics, category, season, behavior, review) | 0.0061 | Spring (-$2.93), Summer (-$3.21), Review Rating (+$1.05) |

The Promotion-Only model is statistically indistinguishable from random noise. The Non-Promotion model at least finds seasonal effects and a weak review rating signal -- but even it explains less than 1%.

**Elasticity results (full model):**

| **Variable** | **Elasticity** | **Interpretation** |
|---|---|---|
| Promo Code | -0.0056 | 1% increase in promo usage changes spend by < 0.01% |
| Shipping upgrades | 0.004 to 0.006 | Negligible effect across all shipping types |
| Subscriber | 0.0019 | Subscription status has no impact on basket size |
| Age | ~0 | No demographic spending difference |
| Gender (Male) | ~0 | No gender spending difference |
| **Review Rating** | **0.0671** | Only variable with a meaningful (though still modest) effect |

Every promotional elasticity is effectively zero. A 10% increase in promo code distribution would change average purchase amount by less than $0.03.

---

## Key findings

Purchase amount at this retailer is almost perfectly stable. Promotions, demographics, product categories, shopping frequency, and purchase history all fail to explain meaningful variation in how much customers spend per transaction.

**1. Promotions do not increase basket size.** Across all eight models and both consolidated approaches, discounts, promo codes, and shipping offers show no statistically significant effect on purchase amount. Promo code users actually spend slightly less (not more) than non-promo users, though the difference is not significant.

**2. The full model explains less than 1% of spending variation.** An R² of 0.0061 means that 99.4% of the variance in purchase amount is driven by factors outside the model -- likely product selection, individual price sensitivity, and purchase occasion. The implication: the retailer cannot engineer larger baskets through promotions.

**3. Seasonality is the only detectable pattern.** Customers spend $2.93 less in Spring and $3.21 less in Summer compared to Fall. These effects are statistically significant but small. Fall and Winter are naturally stronger spending seasons for apparel.

**4. Review rating is the only lever that moves spending.** An elasticity of 0.067 means that a 10% improvement in average review ratings is associated with a roughly 0.7% increase in purchase amount. It's modest, but it's the largest effect in the entire analysis -- and it points toward customer experience rather than price incentives.

**5. Demographics are irrelevant to basket size.** Age, gender, and subscription status show zero meaningful relationship with purchase amount. Targeting promotions by demographic segment would not improve their effectiveness.

---

## Recommendations

Based on the modeling results, six actions for the retailer's marketing team:

**Reduce reliance on blanket promotions.** Discounts and promo codes are not generating incremental revenue. Every dollar spent on blanket promotions is a dollar of margin lost with no corresponding basket size increase. Shift promotional budget toward targeted offers for price-sensitive segments identified through behavioral data.

**Focus on purchase frequency, not basket size.** The data shows basket size is stable regardless of promotional activity. Revenue growth must come from getting customers to buy more often, not spend more per visit. Replenishment reminders, bundle incentives, and loyalty rewards are higher-ROI levers.

**Invest in customer satisfaction.** Review rating is the only variable with a meaningful positive elasticity. Improving product quality, customer service, and the post-purchase experience has a measurable (though modest) impact on spending. Encourage and streamline product review submissions.

**Plan inventory around seasonal spending declines.** Spring and Summer show consistently lower spending. Reduce inventory commitments and promotional spend during these seasons. Redirect media and inventory toward Fall/Winter demand peaks.

**Replace demographic targeting with behavioral segmentation.** Age, gender, and subscription status do not predict spending. Engagement patterns, browsing behavior, and purchase history are more promising segmentation dimensions -- though they require richer data than this dataset contains.

**Optimize product mix over price.** Cross-selling and curated bundles ("complete the look") increase units per transaction without discounting. Higher-margin items should receive shelf priority over items that require promotional support to sell.

---

## Reproduce it

```bash
git clone https://github.com/sai-seetal-pendyala/Promotion-Impact-Consumer-Spending.git
cd Promotion-Impact-Consumer-Spending
```

**Run in SAS (SAS Studio, SAS Viya, or SAS OnDemand):**

```
1. Upload data/shopping_trends.csv to your SAS environment
2. Update the PROC IMPORT path in code/01_analysis.sas
3. Run code/01_analysis.sas
```

The script runs both analysis approaches (incremental + consolidated) and outputs elasticity tables. All 8 regression models, 2 consolidated models, and elasticity calculations are in a single file.

**Data:** The full dataset is included in the [data/](data/) folder.

---

<p align="center">
  Part of <b>Sai Seetal Pendyala</b>'s Analytics Portfolio<br>
  <a href="https://www.linkedin.com/in/sai-seetal-pendyala/">LinkedIn</a> · <a href="https://github.com/sai-seetal-pendyala">GitHub</a>
</p>
