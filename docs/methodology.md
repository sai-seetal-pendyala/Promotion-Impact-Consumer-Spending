# Methodology

---

## Analytical approach

The project uses OLS regression to isolate the effect of promotional variables on purchase amount. OLS was chosen over more complex models (logistic regression, mixed-effects) because the dependent variable is continuous (USD) and the primary goal is coefficient interpretation and elasticity estimation, not prediction.

Two complementary approaches test the same hypothesis from different angles. The incremental approach (8 models) shows what happens as you add variables one block at a time -- revealing that promotional variables contribute almost nothing to explanatory power even when given first entry. The consolidated approach (2 models) directly compares promotion-only versus non-promotion explanatory power.

Elasticities translate regression coefficients into percentage-change terms, making them comparable across variables with different units and scales.

---

## Model selection rationale


| Approach                | Models                                                                                                                     | Why this structure                                                                                                                                                                   |
| ----------------------- | -------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| Incremental (8 models)  | Add predictors in blocks: Promotions → Shipping → Subscription → Demographics → Category/Season → Behavior → Review Rating | Shows marginal contribution of each variable group. If promotions drove spending, early models would show meaningful R² that later models only refine.                               |
| Consolidated (2 models) | Promotion-Only vs Non-Promotion                                                                                            | Direct horse race between promotional levers and everything else. Eliminates confounding from variable order.                                                                        |
| Elasticity              | Applied to both approaches                                                                                                 | Converts coefficients to comparable percentage-change metrics. A coefficient of -0.48 on PromoCode means nothing without context; an elasticity of -0.006 tells you it's irrelevant. |


Alternative approaches considered but not used:

- **Log-log regression** -- mentioned in the proposal but abandoned because purchase amount showed no clear nonlinear relationship with predictors.
- **Conditional logit / mixed logit** -- proposed for modeling choice behavior, but the dataset lacks choice-set structure (no rejected alternatives). The data records completed purchases only.

---

## Assumptions and limitations

**OLS assumptions:**

- Linearity assumed between predictors and purchase amount. Residual plots showed no strong curvature, but the near-zero R² means linearity is not strongly tested.
- Independence assumed across transactions. If the same customer appears multiple times, observations are not independent. The dataset is anonymized so repeat-customer effects cannot be tested.
- Homoscedasticity not formally tested. With R² < 1%, heteroscedasticity would not materially change the conclusion.

**Data limitations:**

- The dataset does not include discount magnitude (only whether a discount was applied). A 5% discount and a 50% discount are treated identically. This compresses the potential effect and may understate promotion sensitivity for large discounts.
- No customer ID means we cannot distinguish between a loyal customer making multiple purchases and separate customers. Customer-level panel effects are unmeasurable.
- The dataset captures completed purchases only. Customers who saw a promotion but did not buy are invisible. Promotion may affect purchase probability (conversion) without affecting purchase amount (basket size).

---

## With more time and data

1. **Add discount magnitude** (percentage or dollar amount) as a continuous predictor. This would test whether larger discounts produce proportionally larger spending effects, or whether the near-zero elasticity holds at all discount levels.
2. **Link to customer IDs** for panel-data models (fixed effects / random effects) that control for individual spending habits and isolate within-customer promotion responsiveness.
3. **Include non-purchasers** to model purchase probability alongside purchase amount. Promotions may be effective at driving conversion (getting someone to buy) even if they do not increase basket size.
4. **A/B test specific promotions** in a controlled setting rather than relying on observational data where promotion assignment is non-random.
5. **Build a two-stage model** -- first estimate the probability of purchase (logistic), then estimate purchase amount conditional on buying (OLS) -- to separate the conversion effect from the basket-size effect.

