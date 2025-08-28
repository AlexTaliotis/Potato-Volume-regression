reg VolumePotatoes1kg DistributionPotatoes1kg19 kgRSPPotatoes1kg19199T kgAvgPricePotatoes1kg19 , robust


describe, fullnames


reg VolumePotatoes1kg VolumePotatoes2kg26688T DistributionPotatoes1kg19 DistributionPotatoes2kg26, robust

reg VolumePotatoes1kg ///
    VolumePotatoes2kg26688T ///
    DistributionPotatoes1kg19 DistributionPotatoes2kg26 ///
    kgRSPPotatoes1kg19199T kgRSPPotatoes2kg26688T ///
    kgAvgPricePotatoes1kg19 kgAvgPricePotatoes2kg26 ///
    PromosPotatoes1kg_lowDisp PromosPotatoes1kg_Disp ///
    PromosPotatoes1kg_HalfPrice PromosPotatoes1kg_MoneyOff ///
    PromosPotatoes1kg_Other PromosPotatoes1kg_lowMoney ///
    PromosPotatoes1kg_MB PromosPotatoes1kg_2for3pn PromosPotatoes1kg_TPR ///
    PromosPotatoes2kg_Disp PromosPotatoes2kg_TPR PromosPotatoes2kg_HalfPrice ///
    PromosPotatoes500g_Disp PromosPotatoes500g_DeepMone ///
    PromosPotatoes500g_MB PromosPotatoes500g_MoneyOff ///
    SeasonalityAverageTemperatur SeasonalitySnowdepthweekl ///
    SeasonalitySnowbinaryifov SeasonalityPrecipitationwee ///
    SeasonalitySunshineDailyHo SeasonalityDFLTAAverageTemp ///
    SeasonalityDFLTASnowdepth SeasonalityDFLTAPrecipitatio ///
    SeasonalityDFLTASunshineDa ///
    SeasonalityNewYearsDay SeasonalityNewYearsBH SeasonalityValentinesDay ///
    SeasonalityGoodFridayBH SeasonalityEasterMondayBH SeasonalityEarlyMayBH ///
    SeasonalitySpringBH SeasonalitySummerBH ///
    SeasonalityChristmasEve SeasonalityChristmasDay SeasonalityChristmasBH ///
    SeasonalityBoxingDay SeasonalityBoxingDayBH SeasonalityNewYearsEve ///
    SeasonalityRoyalWeddingBH SeasonalityDiamondJubileeBH ///
    SeasonalityAllBankHolidays Seasonality2012LondonOlympi ///
    Seasonality2011Riots SeasonalityFootballWorldCup SeasonalityFootballEuros ///
    BE SeasonalityMothersDay SeasonalityFathersDay SeasonalityStPatricksDay ///
    SeasonalityDummyWeek1 SeasonalityDummyWeek2 SeasonalityDummyWeek3 ///
    SeasonalityDummyWeek4 SeasonalityDummyWeek5 SeasonalityDummyWeek6 ///
    SeasonalityDummyWeek7 SeasonalityDummyWeek8 SeasonalityDummyWeek9 ///
    SeasonalityDummyWeek10 SeasonalityDummyWeek11 SeasonalityDummyWeek12 ///
    SeasonalityDummyWeek13 SeasonalityDummyWeek14 SeasonalityDummyWeek15 ///
    SeasonalityDummyWeek16 SeasonalityDummyWeek17 SeasonalityDummyWeek18 ///
    SeasonalityDummyWeek19 SeasonalityDummyWeek20 SeasonalityDummyWeek21 ///
    SeasonalityDummyWeek22 SeasonalityDummyWeek23 SeasonalityDummyWeek24 ///
    SeasonalityDummyWeek25 SeasonalityDummyWeek26 SeasonalityDummyWeek27 ///
    SeasonalityDummyWeek28 SeasonalityDummyWeek29 SeasonalityDummyWeek30 ///
    SeasonalityDummyWeek31 SeasonalityDummyWeek32 SeasonalityDummyWeek33 ///
    SeasonalityDummyWeek34 SeasonalityDummyWeek35 SeasonalityDummyWeek36 ///
    SeasonalityDummyWeek37 SeasonalityDummyWeek38 SeasonalityDummyWeek39 ///
    SeasonalityDummyWeek40 SeasonalityDummyWeek41 SeasonalityDummyWeek42 ///
    SeasonalityDummyWeek43 SeasonalityDummyWeek44 SeasonalityDummyWeek45 ///
    SeasonalityDummyWeek46 SeasonalityDummyWeek47 SeasonalityDummyWeek48 ///
    SeasonalityDummyWeek49 SeasonalityDummyWeek50 SeasonalityDummyWeek51 ///
    SeasonalityDummyWeek52 ///
    EconomyConsumerConfidenceIn DJ Potatoblighthealthconcern ///
    PotatoesMediaNationalActual PotatoesMediaPotatoesTVS ///
    PotatoesMediaPressGRPs PotatoesMediaPressSpend ///
    PotatoesMediaFacebookImpres PotatoesMediaFacebookClicks ///
    PotatoesMediaFacebookSpend PotatoesMediaTVSponsorship ///
    PotatoesMediaPeaceKeeper DU ///
    discountDepth1kg discountDepth2kg, vce(robust)
	
*only significant variables from previous regression with all variables
	reg VolumePotatoes1kg ///
    DistributionPotatoes1kg19 ///
    kgAvgPricePotatoes2kg26 ///
    PromosPotatoes1kg_lowMoney PromosPotatoes1kg_MB ///
    PromosPotatoes1kg_2for3pn PromosPotatoes1kg_TPR ///
    discountDepth2kg ///
    PotatoesMediaPressSpend PotatoesMediaPressGRPs PotatoesMediaPeaceKeeper ///
    SeasonalityFathersDay SeasonalityStPatricksDay, vce(robust)
	
	*included an interaction variables to see the effect of promotions on the sale of 1kg potatoes distribution
	
* create interaction: Distribution × MB promo
gen MBxDist = PromosPotatoes1kg_MB * DistributionPotatoes1kg19

* run your model + the interaction
reg VolumePotatoes1kg ///
    DistributionPotatoes1kg19 ///
    kgAvgPricePotatoes2kg26 ///
    PromosPotatoes1kg_lowMoney PromosPotatoes1kg_MB ///
    PromosPotatoes1kg_2for3pn PromosPotatoes1kg_TPR ///
    discountDepth2kg ///
    PotatoesMediaPressSpend PotatoesMediaPressGRPs PotatoesMediaPeaceKeeper ///
    SeasonalityFathersDay SeasonalityStPatricksDay ///
    MBxDist, vce(robust)

	
*1. Data Exploration
summarize, detail

reg VolumePotatoes1kg VolumePotatoes2kg26688T DistributionPotatoes1kg19 DistributionPotatoes2kg26, vce(robust)

*include recomended prices - significant
reg VolumePotatoes1kg VolumePotatoes2kg26688T DistributionPotatoes2kg26 kgRSPPotatoes1kg19199T kgRSPPotatoes2kg26688T, vce(robust)

*include avg price - recomended priceis insignificant
reg VolumePotatoes1kg VolumePotatoes2kg26688T DistributionPotatoes2kg26 kgRSPPotatoes1kg19199T kgRSPPotatoes2kg26688T kgAvgPricePotatoes1kg19 kgAvgPricePotatoes2kg26, vce(robust)

*price gap and avg price no recomended price
* Price gap for 1kg potatoes
gen PriceGap1kg = kgRSPPotatoes1kg19199T - kgAvgPricePotatoes1kg19

* Price gap for 2kg potatoes
gen PriceGap2kg = kgRSPPotatoes2kg26688T - kgAvgPricePotatoes2kg26

*Best model up to NOW-  only price gap
reg VolumePotatoes1kg VolumePotatoes2kg26688T DistributionPotatoes2kg26 PriceGap1kg PriceGap2kg , vce(robust)


*3. promos - only three promos are significant or not ommited sure to colinearity
reg VolumePotatoes1kg VolumePotatoes2kg26688T DistributionPotatoes2kg26 PriceGap1kg PriceGap2kg PromosPotatoes1kg_lowDisp PromosPotatoes1kg_2for3pn  PromosPotatoes1kg_TPR, vce(robust)

*4. including economic factors
reg VolumePotatoes1kg EconomyConsumerConfidenceIn DJ Potatoblighthealthconcern PotatoesMediaNationalActual PotatoesMediaPotatoesTVS PotatoesMediaPressGRPs PotatoesMediaPressSpend PotatoesMediaFacebookImpres PotatoesMediaFacebookClicks PotatoesMediaFacebookSpend PotatoesMediaTVSponsorship PotatoesMediaPeaceKeeper DU, vce(robust)

describe, fullnames
* economic factors are insignificant so ommited
*economic factors regression - media spending is the strongest
*BASE MODEL -  without seasonality how does promos and media spending affect 1kg sales
reg VolumePotatoes1kg VolumePotatoes2kg26688T DistributionPotatoes2kg26 PriceGap1kg PriceGap2kg PromosPotatoes1kg_lowDisp PromosPotatoes1kg_2for3pn  PromosPotatoes1kg_TPR PotatoesMediaNationalActual PotatoesMediaPotatoesTVS PotatoesMediaPressGRPs PotatoesMediaPressSpend PotatoesMediaFacebookImpres PotatoesMediaFacebookClicks PotatoesMediaFacebookSpend PotatoesMediaTVSponsorship PotatoesMediaPeaceKeeper, vce(robust)

*Drawing actual vs fitted
* 2) Fitted values
predict yhat, xb

* 3) Actual vs Fitted scatter with 45° reference line
twoway ///
 (scatter VolumePotatoes1kg yhat, msymbol(o) msize(small)) ///
 (line yhat yhat, sort lpattern(dash)), ///
 title("Actual vs Fitted (OLS)") ///
 ytitle("Actual Volume – 1kg") xtitle("Fitted Volume – 1kg") ///
 legend(off)

 
 twoway (line VolumePotatoes1kg Date, sort lcolor(blue)) ///
       (line yhat Date, sort lcolor(red)), ///
       title("Actual vs Fitted over Time") legend(order(1 "Actual" 2 "Fitted"))

*with seasonality
reg VolumePotatoes1kg VolumePotatoes2kg26688T DistributionPotatoes2kg26 PriceGap1kg PriceGap2kg PromosPotatoes1kg_lowDisp PromosPotatoes1kg_2for3pn  PromosPotatoes1kg_TPR PotatoesMediaNationalActual PotatoesMediaPotatoesTVS PotatoesMediaPressGRPs PotatoesMediaPressSpend PotatoesMediaFacebookImpres PotatoesMediaFacebookClicks PotatoesMediaFacebookSpend PotatoesMediaTVSponsorship PotatoesMediaPeaceKeeper SeasonalityChristmasDay  SeasonalityEasterMondayBH SeasonalityGoodFridayBH SeasonalityNewYearsDay SeasonalityStPatricksDay SeasonalityMothersDay SeasonalityFathersDay SeasonalityAllBankHolidays SeasonalityAverageTemperatur SeasonalityPrecipitationwee SeasonalitySunshineDailyHo, vce(robust)

* After running your regression with seasonality:
predict yhat_seasonal, xb

* Plot actual vs fitted over time
twoway (line VolumePotatoes1kg Date, sort lcolor(blue)) ///
       (line yhat_seasonal Date, sort lcolor(red)), ///
       title("Actual vs Fitted over Time (with Seasonality)") ///
       legend(order(1 "Actual" 2 "Fitted")) ///
       ytitle("Volume – 1kg Potatoes") xtitle("Date")

	   
	   
*Let's add interaction variables for seasonality - example 1 press spent on all bank holidays

* ST patricks day seems barely significant- i suspect that people eat more poatoes during tht day and i want to investigate wether the promos help
reg VolumePotatoes1kg SeasonalityChristmasDay  SeasonalityEasterMondayBH SeasonalityGoodFridayBH SeasonalityNewYearsDay SeasonalityStPatricksDay SeasonalityMothersDay SeasonalityFathersDay SeasonalityAllBankHolidays SeasonalityAverageTemperatur SeasonalityPrecipitationwee SeasonalitySunshineDailyHo, vce(robust)

*single promo variable 
gen PromoCluster = PromosPotatoes1kg_lowDisp + PromosPotatoes1kg_2for3pn + PromosPotatoes1kg_TPR

*Gen interaction variable
gen PromoCluster_StPatricks = PromoCluster * SeasonalityStPatricksDay


*ST patricks does not work bcz not enough observations
reg VolumePotatoes1kg VolumePotatoes2kg26688T DistributionPotatoes2kg26 PriceGap1kg PriceGap2kg  PotatoesMediaNationalActual PotatoesMediaPotatoesTVS PotatoesMediaPressGRPs PotatoesMediaPressSpend PotatoesMediaFacebookImpres PotatoesMediaFacebookClicks PotatoesMediaFacebookSpend PotatoesMediaTVSponsorship PotatoesMediaPeaceKeeper PromoCluster SeasonalityStPatricksDay PromoCluster_StPatricks, vce(robust)



*try all bank holidays
gen PromoCluster_AllBankHolidays= PromoCluster*SeasonalityAllBankHolidays

reg VolumePotatoes1kg VolumePotatoes2kg26688T DistributionPotatoes2kg26 PriceGap1kg PriceGap2kg  PotatoesMediaNationalActual PotatoesMediaPotatoesTVS PotatoesMediaPressGRPs PotatoesMediaPressSpend PotatoesMediaFacebookImpres PotatoesMediaFacebookClicks PotatoesMediaFacebookSpend PotatoesMediaTVSponsorship PotatoesMediaPeaceKeeper PromoCluster SeasonalityAllBankHolidays PromoCluster_AllBankHolidays, vce(robust)

* Try final interaction of all holidays
gen HolidayCluster = (SeasonalityChristmasDay==1 | SeasonalityEasterMondayBH==1 | ///
                      SeasonalityGoodFridayBH==1 | SeasonalityNewYearsDay==1 | ///
                      SeasonalityAllBankHolidays>0 | ///
                      SeasonalityMothersDay==1 | SeasonalityFathersDay==1)

gen PromoCluster_Holidays = PromoCluster * HolidayCluster
					  
reg VolumePotatoes1kg VolumePotatoes2kg26688T DistributionPotatoes2kg26 PriceGap1kg PriceGap2kg  PotatoesMediaNationalActual PotatoesMediaPotatoesTVS PotatoesMediaPressGRPs PotatoesMediaPressSpend PotatoesMediaFacebookImpres PotatoesMediaFacebookClicks PotatoesMediaFacebookSpend PotatoesMediaTVSponsorship PotatoesMediaPeaceKeeper PromoCluster SeasonalityChristmasDay SeasonalityEasterMondayBH SeasonalityGoodFridayBH SeasonalityNewYearsDay SeasonalityAllBankHolidays SeasonalityMothersDay SeasonalityFathersDay PromoCluster_Holidays, vce(robust)


*Ftest to see if you should keep seasonal dummies and interactions
* Run your regression
reg VolumePotatoes1kg VolumePotatoes2kg26688T DistributionPotatoes2kg26 PriceGap1kg PriceGap2kg ///
    PotatoesMediaNationalActual PotatoesMediaPotatoesTVS PotatoesMediaPressGRPs PotatoesMediaPressSpend ///
    PotatoesMediaFacebookImpres PotatoesMediaFacebookClicks PotatoesMediaFacebookSpend ///
    PotatoesMediaTVSponsorship PotatoesMediaPeaceKeeper PromoCluster ///
    SeasonalityChristmasDay SeasonalityEasterMondayBH SeasonalityGoodFridayBH ///
    SeasonalityNewYearsDay SeasonalityAllBankHolidays SeasonalityMothersDay SeasonalityFathersDay ///
    PromoCluster_Holidays, vce(robust)

* Joint significance test for ALL seasonal dummies
test SeasonalityChristmasDay SeasonalityEasterMondayBH SeasonalityGoodFridayBH ///
     SeasonalityNewYearsDay SeasonalityAllBankHolidays SeasonalityMothersDay SeasonalityFathersDay

* Joint significance test for interaction only
test PromoCluster_Holidays
					  
*FINAL MODEL
reg VolumePotatoes1kg VolumePotatoes2kg26688T DistributionPotatoes2kg26 PriceGap1kg PriceGap2kg PromosPotatoes1kg_lowDisp PromosPotatoes1kg_2for3pn  PromosPotatoes1kg_TPR PotatoesMediaNationalActual PotatoesMediaPotatoesTVS PotatoesMediaPressGRPs PotatoesMediaPressSpend PotatoesMediaFacebookImpres PotatoesMediaFacebookClicks PotatoesMediaFacebookSpend PotatoesMediaTVSponsorship PotatoesMediaPeaceKeeper, vce(robust)


