/* =====================================================
   Promotion Impact on Consumer Spending
   Course: MAX 526 / MSC 651 -- Quantitative Models for Marketing
   
   Approach 1: Incremental regression models (8 models)
   Approach 2: Consolidated models (Promotion vs Non-Promotion)
   Elasticity calculations for both approaches
   ===================================================== */


/* ----- IMPORT & INSPECT ----- */

PROC IMPORT DATAFILE = "data/shopping_trends.csv"
    OUT = shopping_trend DBMS = CSV REPLACE;
RUN;

PROC PRINT DATA = shopping_trend (obs=10); RUN;
PROC CONTENTS DATA = shopping_trend; RUN;


/* ----- DROP UNUSED VARIABLES ----- */

DATA shoptrend_clean;
    SET shopping_trend;
    DROP Customer_ID Item_Purchased Location Size Color
         Payment_Method Preferred_Payment_Method;
RUN;


/* ----- EXPLORATORY ANALYSIS ----- */

PROC MEANS DATA=shoptrend_clean MAXDEC=2;
    VAR Purchase_Amount__USD_;
RUN;

PROC FREQ DATA=shoptrend_clean;
    TABLE Discount_Applied Promo_Code_Used Shipping_Type;
RUN;

PROC MEANS DATA=shoptrend_clean MEAN MAXDEC=2;
    CLASS Discount_Applied;
    VAR Purchase_Amount__USD_;
RUN;

PROC MEANS DATA=shoptrend_clean MEAN MAXDEC=2;
    CLASS Promo_Code_Used;
    VAR Purchase_Amount__USD_;
RUN;

PROC MEANS DATA=shoptrend_clean MEAN MAXDEC=2;
    CLASS Shipping_Type;
    VAR Purchase_Amount__USD_;
RUN;

PROC MEANS DATA=shoptrend_clean;
    VAR Age;
RUN;

PROC FREQ DATA=shoptrend_clean;
    TABLE Gender Subscription_Status;
RUN;

PROC MEANS DATA=shoptrend_clean MEAN MAXDEC=2;
    CLASS Category;
    VAR Purchase_Amount__USD_;
RUN;

PROC MEANS DATA=shoptrend_clean MEAN MAXDEC=2;
    CLASS Season;
    VAR Purchase_Amount__USD_;
RUN;

PROC TABULATE DATA=shoptrend_clean FORMAT=9.2;
    CLASS Discount_Applied Promo_Code_Used Shipping_Type;
    VAR Purchase_Amount__USD_;
    TABLE (Discount_Applied ALL) * (Promo_Code_Used ALL) * (Shipping_Type ALL),
          (Purchase_Amount__USD_) * (N MEAN MEDIAN MIN MAX);
RUN;


/* ----- DUMMY VARIABLE CREATION ----- */

DATA shoptrend_final;
    SET shoptrend_clean;

    IF Discount_Applied = "Yes" THEN Discount = 1; ELSE Discount = 0;
    IF Promo_Code_Used = "Yes" THEN PromoCode = 1; ELSE PromoCode = 0;
    IF Subscription_Status = "Yes" THEN Subscriber = 1; ELSE Subscriber = 0;
    IF Gender = "Male" THEN Male = 1; ELSE Male = 0;

    /* Shipping Type -- baseline: Standard */
    Shipping_2Day = 0; Shipping_Express = 0; Shipping_Free = 0;
    Shipping_NextDay = 0; Shipping_StorePickup = 0;
    IF Shipping_Type = "2-Day Shipping" THEN Shipping_2Day = 1;
    ELSE IF Shipping_Type = "Express" THEN Shipping_Express = 1;
    ELSE IF Shipping_Type = "Free Shipping" THEN Shipping_Free = 1;
    ELSE IF Shipping_Type = "Next Day Air" THEN Shipping_NextDay = 1;
    ELSE IF Shipping_Type = "Store Pickup" THEN Shipping_StorePickup = 1;

    /* Category -- baseline: Accessories */
    Category_Clothing = 0; Category_Footwear = 0; Category_Outerwear = 0;
    IF Category = "Clothing" THEN Category_Clothing = 1;
    ELSE IF Category = "Footwear" THEN Category_Footwear = 1;
    ELSE IF Category = "Outerwear" THEN Category_Outerwear = 1;

    /* Season -- baseline: Fall */
    Season_Spring = 0; Season_Summer = 0; Season_Winter = 0;
    IF Season = "Spring" THEN Season_Spring = 1;
    ELSE IF Season = "Summer" THEN Season_Summer = 1;
    ELSE IF Season = "Winter" THEN Season_Winter = 1;

    /* Frequency -- baseline: Monthly */
    Freq_Annually = 0; Freq_BiWeekly = 0; Freq_Every3Mon = 0;
    Freq_Fortnightly = 0; Freq_Quarterly = 0; Freq_Weekly = 0;
    IF Frequency_of_Purchases = "Annually" THEN Freq_Annually = 1;
    ELSE IF Frequency_of_Purchases = "Bi-Weekly" THEN Freq_BiWeekly = 1;
    ELSE IF Frequency_of_Purchases = "Every 3 Mon" THEN Freq_Every3Mon = 1;
    ELSE IF Frequency_of_Purchases = "Fortnightly" THEN Freq_Fortnightly = 1;
    ELSE IF Frequency_of_Purchases = "Quarterly" THEN Freq_Quarterly = 1;
    ELSE IF Frequency_of_Purchases = "Weekly" THEN Freq_Weekly = 1;

    DROP Discount_Applied Promo_Code_Used Shipping_Type
         Subscription_Status Gender Category Season Frequency_of_Purchases;
RUN;


/* =====================================================
   APPROACH 1: INCREMENTAL REGRESSION MODELS
   Each model adds a new block of predictors to measure
   marginal contribution to explaining Purchase Amount.
   ===================================================== */

PROC REG DATA=shoptrend_final PLOTS=NONE;
    /* Model 1: Discount only */
    M1: MODEL Purchase_Amount__USD_ = Discount;
    /* Model 2: + Promo Code */
    M2: MODEL Purchase_Amount__USD_ = PromoCode;
    /* Model 3: + Shipping Type */
    M3: MODEL Purchase_Amount__USD_ = PromoCode Shipping_2Day Shipping_Express
        Shipping_Free Shipping_NextDay Shipping_StorePickup;
    /* Model 4: + Subscription */
    M4: MODEL Purchase_Amount__USD_ = PromoCode Shipping_2Day Shipping_Express
        Shipping_Free Shipping_NextDay Shipping_StorePickup Subscriber;
    /* Model 5: + Demographics */
    M5: MODEL Purchase_Amount__USD_ = PromoCode Shipping_2Day Shipping_Express
        Shipping_Free Shipping_NextDay Shipping_StorePickup Subscriber Age Male;
    /* Model 6: + Category & Season */
    M6: MODEL Purchase_Amount__USD_ = PromoCode Shipping_2Day Shipping_Express
        Shipping_Free Shipping_NextDay Shipping_StorePickup Subscriber Age Male
        Category_Clothing Category_Footwear Category_Outerwear
        Season_Spring Season_Summer Season_Winter;
    /* Model 7: + Frequency & Previous Purchases */
    M7: MODEL Purchase_Amount__USD_ = PromoCode Shipping_2Day Shipping_Express
        Shipping_Free Shipping_NextDay Shipping_StorePickup Subscriber Age Male
        Category_Clothing Category_Footwear Category_Outerwear
        Season_Spring Season_Summer Season_Winter
        Freq_Annually Freq_BiWeekly Freq_Every3Mon Freq_Fortnightly
        Freq_Quarterly Freq_Weekly Previous_Purchases;
    /* Model 8: Full model + Review Rating */
    M8: MODEL Purchase_Amount__USD_ = PromoCode Shipping_2Day Shipping_Express
        Shipping_Free Shipping_NextDay Shipping_StorePickup Subscriber Age Male
        Category_Clothing Category_Footwear Category_Outerwear
        Season_Spring Season_Summer Season_Winter
        Freq_Annually Freq_BiWeekly Freq_Every3Mon Freq_Fortnightly
        Freq_Quarterly Freq_Weekly Previous_Purchases Review_Rating;
RUN; QUIT;


/* ----- APPROACH 1: ELASTICITY ----- */

PROC REG DATA=shoptrend_final PLOTS=NONE OUTEST=est_increment_reg;
    MODEL Purchase_Amount__USD_ = PromoCode Shipping_2Day Shipping_Express
        Shipping_Free Shipping_NextDay Shipping_StorePickup Subscriber Age Male
        Category_Clothing Category_Footwear Category_Outerwear
        Season_Spring Season_Summer Season_Winter
        Freq_Annually Freq_BiWeekly Freq_Every3Mon Freq_Fortnightly
        Freq_Quarterly Freq_Weekly Previous_Purchases Review_Rating;
RUN; QUIT;

PROC MEANS DATA=shoptrend_final MEAN;
    VAR Purchase_Amount__USD_ PromoCode Shipping_2Day Shipping_Express
        Shipping_Free Shipping_NextDay Shipping_StorePickup Subscriber Age Male
        Category_Clothing Category_Footwear Category_Outerwear
        Season_Spring Season_Summer Season_Winter
        Freq_Annually Freq_BiWeekly Freq_Every3Mon Freq_Fortnightly
        Freq_Quarterly Freq_Weekly Previous_Purchases Review_Rating;
    OUTPUT OUT=means_full MEAN=/AUTONAME;
RUN;

DATA elasticity_full;
    MERGE est_increment_reg(DROP=_TYPE_) means_full(DROP=_TYPE_);
    LENGTH Model $10;
    Model = "Full";
    YMean = Purchase_Amount__USD__Mean;
    E_PromoCode       = PromoCode * (PromoCode_Mean / YMean);
    E_Ship_2Day       = Shipping_2Day * (Shipping_2Day_Mean / YMean);
    E_Ship_Express    = Shipping_Express * (Shipping_Express_Mean / YMean);
    E_Ship_Free       = Shipping_Free * (Shipping_Free_Mean / YMean);
    E_Ship_NextDay    = Shipping_NextDay * (Shipping_NextDay_Mean / YMean);
    E_Ship_StorePickup= Shipping_StorePickup * (Shipping_StorePickup_Mean / YMean);
    E_Subscriber      = Subscriber * (Subscriber_Mean / YMean);
    E_Age             = Age * (Age_Mean / YMean);
    E_Male            = Male * (Male_Mean / YMean);
    E_Cat_Clothing    = Category_Clothing * (Category_Clothing_Mean / YMean);
    E_Cat_Footwear    = Category_Footwear * (Category_Footwear_Mean / YMean);
    E_Cat_Outerwear   = Category_Outerwear * (Category_Outerwear_Mean / YMean);
    E_Season_Spring   = Season_Spring * (Season_Spring_Mean / YMean);
    E_Season_Summer   = Season_Summer * (Season_Summer_Mean / YMean);
    E_Season_Winter   = Season_Winter * (Season_Winter_Mean / YMean);
    E_Freq_Annually   = Freq_Annually * (Freq_Annually_Mean / YMean);
    E_Freq_BiWeekly   = Freq_BiWeekly * (Freq_BiWeekly_Mean / YMean);
    E_Freq_Every3Mon  = Freq_Every3Mon * (Freq_Every3Mon_Mean / YMean);
    E_Freq_Fortnightly= Freq_Fortnightly * (Freq_Fortnightly_Mean / YMean);
    E_Freq_Quarterly  = Freq_Quarterly * (Freq_Quarterly_Mean / YMean);
    E_Freq_Weekly     = Freq_Weekly * (Freq_Weekly_Mean / YMean);
    E_PreviousPurchases = Previous_Purchases * (Previous_Purchases_Mean / YMean);
    E_ReviewRating    = Review_Rating * (Review_Rating_Mean / YMean);
    KEEP Model E_:;
RUN;

PROC PRINT DATA=elasticity_full; RUN;


/* =====================================================
   APPROACH 2: CONSOLIDATED MODELS
   Promotion-Only vs Non-Promotion comparison
   ===================================================== */

/* ----- Promotion-Only Model ----- */

PROC REG DATA=shoptrend_final PLOTS=NONE OUTEST=est_promo_only;
    MODEL Purchase_Amount__USD_ = PromoCode Shipping_2Day Shipping_Express
        Shipping_Free Shipping_NextDay Shipping_StorePickup Subscriber;
RUN; QUIT;

PROC MEANS DATA=shoptrend_final MEAN NOPRINT;
    VAR Purchase_Amount__USD_ PromoCode Shipping_2Day Shipping_Express
        Shipping_Free Shipping_NextDay Shipping_StorePickup Subscriber;
    OUTPUT OUT=means_promo MEAN=/AUTONAME;
RUN;

DATA elasticity_promo;
    MERGE est_promo_only(DROP=_TYPE_ _MODEL_)
          means_promo(DROP=_TYPE_ _FREQ_);
    LENGTH Model $20;
    Model = "PromoOnly";
    YMean = Purchase_Amount__USD__Mean;
    E_PromoCode       = PromoCode * (PromoCode_Mean / YMean);
    E_Ship_2Day       = Shipping_2Day * (Shipping_2Day_Mean / YMean);
    E_Ship_Express    = Shipping_Express * (Shipping_Express_Mean / YMean);
    E_Ship_Free       = Shipping_Free * (Shipping_Free_Mean / YMean);
    E_Ship_NextDay    = Shipping_NextDay * (Shipping_NextDay_Mean / YMean);
    E_Ship_StorePickup= Shipping_StorePickup * (Shipping_StorePickup_Mean / YMean);
    E_Subscriber      = Subscriber * (Subscriber_Mean / YMean);
    KEEP Model E_:;
RUN;

PROC PRINT DATA=elasticity_promo; RUN;


/* ----- Non-Promotion Variables Model ----- */

PROC REG DATA=shoptrend_final PLOTS=NONE OUTEST=est_nonpromo;
    MODEL Purchase_Amount__USD_ = Age Male Review_Rating Previous_Purchases
        Category_Clothing Category_Footwear Category_Outerwear
        Season_Spring Season_Summer Season_Winter
        Freq_Annually Freq_BiWeekly Freq_Every3Mon Freq_Fortnightly
        Freq_Quarterly Freq_Weekly;
RUN; QUIT;

PROC MEANS DATA=shoptrend_final MEAN NOPRINT;
    VAR Purchase_Amount__USD_ Age Male Review_Rating Previous_Purchases
        Category_Clothing Category_Footwear Category_Outerwear
        Season_Spring Season_Summer Season_Winter
        Freq_Annually Freq_BiWeekly Freq_Every3Mon Freq_Fortnightly
        Freq_Quarterly Freq_Weekly;
    OUTPUT OUT=means_nonpromo MEAN=/AUTONAME;
RUN;

DATA elasticity_nonpromo;
    MERGE est_nonpromo(DROP=_TYPE_ _MODEL_)
          means_nonpromo(DROP=_TYPE_ _FREQ_);
    LENGTH Model $20;
    Model = "NonPromo";
    YMean = Purchase_Amount__USD__Mean;
    E_Age        = Age * (Age_Mean / YMean);
    E_Male       = Male * (Male_Mean / YMean);
    E_Review     = Review_Rating * (Review_Rating_Mean / YMean);
    E_PrevPurch  = Previous_Purchases * (Previous_Purchases_Mean / YMean);
    E_Cat_Cloth  = Category_Clothing * (Category_Clothing_Mean / YMean);
    E_Cat_Foot   = Category_Footwear * (Category_Footwear_Mean / YMean);
    E_Cat_Out    = Category_Outerwear * (Category_Outerwear_Mean / YMean);
    E_Spring     = Season_Spring * (Season_Spring_Mean / YMean);
    E_Summer     = Season_Summer * (Season_Summer_Mean / YMean);
    E_Winter     = Season_Winter * (Season_Winter_Mean / YMean);
    E_Freq_Ann   = Freq_Annually * (Freq_Annually_Mean / YMean);
    E_Freq_BW    = Freq_BiWeekly * (Freq_BiWeekly_Mean / YMean);
    E_Freq_3Mon  = Freq_Every3Mon * (Freq_Every3Mon_Mean / YMean);
    E_Freq_Fort  = Freq_Fortnightly * (Freq_Fortnightly_Mean / YMean);
    E_Freq_Qtr   = Freq_Quarterly * (Freq_Quarterly_Mean / YMean);
    E_Freq_Week  = Freq_Weekly * (Freq_Weekly_Mean / YMean);
    KEEP Model E_:;
RUN;

PROC PRINT DATA=elasticity_nonpromo; RUN;
