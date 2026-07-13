/* =====================================================
   Promotion Impact on Consumer Spending
   Course: MAX 526 / MSC 651 -- Quantitative Models for Marketing
   
   Approach 1: Incremental regression models (8 models)
   Approach 2: Consolidated models (Promotion vs Non-Promotion)
   Elasticity calculations for both approaches
   ===================================================== */


/* ----- IMPORT & INSPECT ----- */

/* ----- INLINE SAMPLE DATA (substitutes the PROC IMPORT of shopping_trends.csv) ----- */
DATA shopping_trend;
    LENGTH Discount_Applied $3 Promo_Code_Used $3 Shipping_Type $14 Subscription_Status $3 Gender $6 Category $11 Season $6 Frequency_of_Purchases $14;
    INFILE DATALINES DSD MISSOVER;
    INPUT Discount_Applied $ Promo_Code_Used $ Shipping_Type $ Subscription_Status $ Age Gender $ Category $ Season $ Frequency_of_Purchases $ Previous_Purchases Review_Rating Purchase_Amount__USD_;
DATALINES;
Yes,Yes,Express,Yes,55,Male,Clothing,Winter,Fortnightly,14,3.1,53
Yes,Yes,Express,Yes,70,Male,Clothing,Summer,Monthly,18,4.2,60
Yes,Yes,Free Shipping,Yes,50,Male,Clothing,Spring,Fortnightly,50,4.7,91
Yes,Yes,Express,Yes,50,Male,Footwear,Summer,Fortnightly,29,4.6,32
Yes,Yes,Standard,Yes,35,Male,Clothing,Fall,Annually,40,4,26
Yes,Yes,Free Shipping,Yes,51,Male,Outerwear,Fall,Monthly,34,4.3,25
Yes,Yes,Next Day Air,Yes,20,Male,Accessories,Summer,Weekly,24,3.7,39
Yes,Yes,Express,Yes,69,Male,Outerwear,Spring,Quarterly,32,4.2,33
Yes,Yes,Next Day Air,Yes,38,Male,Clothing,Spring,Annually,6,3.4,89
Yes,Yes,Standard,Yes,28,Male,Clothing,Winter,Bi-Weekly,24,3.9,90
Yes,Yes,2-Day Shipping,Yes,25,Male,Accessories,Winter,Annually,19,3.2,71
Yes,Yes,2-Day Shipping,Yes,42,Male,Footwear,Winter,Fortnightly,21,4.1,94
Yes,Yes,Free Shipping,Yes,34,Male,Accessories,Fall,Quarterly,16,5,38
Yes,Yes,Store Pickup,Yes,65,Male,Clothing,Spring,Fortnightly,33,5,20
Yes,Yes,Free Shipping,Yes,62,Male,Clothing,Winter,Bi-Weekly,45,3.4,74
Yes,Yes,Next Day Air,Yes,69,Male,Clothing,Fall,Every 3 Months,5,2.8,23
Yes,Yes,Express,Yes,55,Male,Clothing,Fall,Annually,21,3.4,87
Yes,Yes,Express,Yes,59,Male,Clothing,Fall,Monthly,23,4.7,83
Yes,Yes,Store Pickup,Yes,18,Male,Clothing,Winter,Weekly,1,3.4,71
Yes,Yes,Free Shipping,Yes,22,Male,Clothing,Summer,Every 3 Months,23,4.7,79
Yes,Yes,Free Shipping,Yes,34,Male,Footwear,Spring,Quarterly,38,3.6,26
Yes,Yes,Next Day Air,Yes,55,Male,Accessories,Winter,Quarterly,28,4.8,36
Yes,Yes,Free Shipping,Yes,19,Male,Outerwear,Fall,Weekly,33,3.1,26
Yes,Yes,Express,Yes,29,Male,Clothing,Spring,Weekly,46,3.4,91
Yes,Yes,Free Shipping,Yes,31,Male,Footwear,Summer,Weekly,28,2.7,84
Yes,Yes,2-Day Shipping,Yes,58,Male,Clothing,Summer,Weekly,2,3.8,40
Yes,Yes,Standard,Yes,28,Male,Footwear,Summer,Fortnightly,36,3,97
Yes,Yes,2-Day Shipping,No,59,Male,Clothing,Spring,Bi-Weekly,10,3.3,70
Yes,Yes,2-Day Shipping,No,68,Male,Accessories,Spring,Quarterly,20,4.1,50
Yes,Yes,Express,No,67,Male,Clothing,Spring,Monthly,20,3.7,73
Yes,Yes,Express,No,57,Male,Clothing,Spring,Bi-Weekly,33,3.2,62
Yes,Yes,Next Day Air,No,41,Male,Clothing,Winter,Monthly,16,3.8,62
Yes,Yes,Free Shipping,No,62,Male,Accessories,Winter,Annually,8,3,37
Yes,Yes,Standard,No,24,Male,Clothing,Winter,Monthly,20,3.4,28
Yes,Yes,Free Shipping,No,40,Male,Footwear,Spring,Monthly,17,4.6,50
Yes,Yes,Store Pickup,No,28,Male,Accessories,Winter,Fortnightly,18,4.5,69
Yes,Yes,Next Day Air,No,36,Male,Accessories,Winter,Weekly,10,3.5,28
Yes,Yes,Next Day Air,No,58,Male,Footwear,Fall,Monthly,2,4.2,47
Yes,Yes,2-Day Shipping,No,28,Male,Accessories,Spring,Weekly,43,4.1,67
Yes,Yes,2-Day Shipping,No,29,Male,Accessories,Summer,Weekly,50,2.7,59
Yes,Yes,Free Shipping,No,57,Male,Accessories,Winter,Weekly,3,3.8,84
Yes,Yes,2-Day Shipping,No,48,Male,Clothing,Winter,Bi-Weekly,22,2.8,54
Yes,Yes,Free Shipping,No,68,Male,Outerwear,Spring,Weekly,18,4.6,51
No,No,Next Day Air,No,65,Male,Clothing,Summer,Weekly,41,3.3,35
No,No,Standard,No,69,Male,Clothing,Winter,Every 3 Months,30,4.7,47
No,No,Next Day Air,No,56,Male,Accessories,Spring,Monthly,45,4.6,20
No,No,Express,No,60,Male,Accessories,Spring,Fortnightly,21,3.7,40
No,No,2-Day Shipping,No,34,Male,Accessories,Spring,Fortnightly,19,4.5,53
No,No,Standard,No,43,Male,Clothing,Summer,Monthly,24,4.6,64
No,No,Express,No,65,Male,Accessories,Spring,Bi-Weekly,32,4.9,81
No,No,Free Shipping,No,43,Male,Accessories,Summer,Every 3 Months,26,4.6,78
No,No,Express,No,35,Male,Accessories,Spring,Bi-Weekly,39,4,42
No,No,2-Day Shipping,No,29,Male,Footwear,Fall,Bi-Weekly,10,3.7,84
No,No,2-Day Shipping,No,60,Male,Clothing,Fall,Fortnightly,23,3.1,21
No,No,Standard,No,60,Male,Accessories,Fall,Every 3 Months,40,4.4,34
No,No,Standard,No,38,Male,Clothing,Winter,Annually,32,4.8,73
No,No,Free Shipping,No,38,Male,Footwear,Spring,Every 3 Months,16,3.2,34
No,No,Next Day Air,No,30,Male,Footwear,Fall,Quarterly,5,4.7,65
No,No,2-Day Shipping,No,53,Male,Accessories,Winter,Monthly,50,3.1,22
No,No,Next Day Air,No,37,Male,Clothing,Winter,Annually,21,2.9,20
No,No,Standard,No,63,Male,Clothing,Summer,Fortnightly,37,2.6,24
No,No,2-Day Shipping,No,40,Male,Accessories,Spring,Monthly,22,4,77
No,No,Next Day Air,No,22,Male,Clothing,Fall,Every 3 Months,47,4,69
No,No,2-Day Shipping,No,53,Male,Accessories,Fall,Quarterly,23,3.6,37
No,No,Store Pickup,No,67,Male,Accessories,Summer,Weekly,37,3.2,79
No,No,Express,No,47,Male,Outerwear,Winter,Fortnightly,39,3.9,80
No,No,2-Day Shipping,No,27,Male,Accessories,Summer,Fortnightly,26,4.6,63
No,No,Express,No,58,Male,Accessories,Fall,Monthly,14,2.9,88
No,No,2-Day Shipping,No,23,Female,Clothing,Summer,Monthly,46,3.3,20
No,No,2-Day Shipping,No,43,Female,Clothing,Winter,Monthly,48,3.3,25
No,No,Store Pickup,No,23,Female,Accessories,Winter,Annually,37,4.1,32
No,No,Standard,No,32,Female,Clothing,Fall,Weekly,13,3,89
No,No,Free Shipping,No,49,Female,Clothing,Spring,Every 3 Months,45,3.9,62
No,No,Free Shipping,No,68,Female,Accessories,Winter,Every 3 Months,3,2.8,21
No,No,Free Shipping,No,42,Female,Accessories,Spring,Weekly,29,4.2,33
No,No,Store Pickup,No,54,Female,Clothing,Spring,Every 3 Months,43,2.8,91
No,No,2-Day Shipping,No,44,Female,Outerwear,Fall,Fortnightly,13,3.8,25
No,No,Express,No,51,Female,Clothing,Fall,Every 3 Months,13,2.8,53
No,No,Next Day Air,No,53,Female,Outerwear,Winter,Every 3 Months,14,2.9,27
No,No,Next Day Air,No,64,Female,Footwear,Winter,Weekly,11,4.9,44
No,No,Store Pickup,No,46,Female,Clothing,Fall,Fortnightly,32,4,76
No,No,Store Pickup,No,62,Female,Accessories,Winter,Quarterly,4,2.9,89
No,No,Free Shipping,No,61,Female,Accessories,Winter,Weekly,39,2.8,94
No,No,Express,No,61,Female,Clothing,Summer,Weekly,4,2.8,57
No,No,Store Pickup,No,39,Female,Accessories,Summer,Every 3 Months,41,4,99
No,No,Standard,No,48,Female,Accessories,Summer,Every 3 Months,4,2.9,68
No,No,Next Day Air,No,42,Female,Clothing,Fall,Weekly,15,2.8,45
No,No,Next Day Air,No,60,Female,Clothing,Fall,Monthly,50,3.1,90
No,No,2-Day Shipping,No,36,Female,Footwear,Summer,Every 3 Months,46,4.8,44
No,No,Store Pickup,No,43,Female,Footwear,Spring,Bi-Weekly,31,3.1,66
No,No,2-Day Shipping,No,49,Female,Footwear,Fall,Monthly,14,4.9,96
No,No,2-Day Shipping,No,44,Female,Clothing,Summer,Fortnightly,11,3.4,34
No,No,2-Day Shipping,No,23,Female,Accessories,Spring,Annually,40,3.5,55
No,No,Next Day Air,No,39,Female,Accessories,Winter,Every 3 Months,48,3.3,54
No,No,2-Day Shipping,No,67,Female,Accessories,Winter,Every 3 Months,47,3,50
No,No,Free Shipping,No,28,Female,Clothing,Summer,Annually,2,3.2,65
No,No,Next Day Air,No,24,Female,Clothing,Summer,Fortnightly,26,2.7,51
No,No,Free Shipping,No,39,Female,Accessories,Summer,Fortnightly,17,3.2,66
No,No,Free Shipping,No,70,Female,Accessories,Spring,Every 3 Months,17,3.2,41
No,No,Standard,No,64,Female,Outerwear,Spring,Monthly,49,4.9,57
;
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
