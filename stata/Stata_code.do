***Analytical code
** Creating and recategorizing variables to be used for the analyses**

**outcomes variables
*all other conutries
recode v484b 8=.,gen(cervical_var)
recode v484a 8=.,gen(breastc_var)
clonevar hiv_testing=v781
*Gabon
clonevar cervical_var=s1326
clonevar hiv_testing=v781

**Exposure variable
*Burkina-Faso, Ghana, Kenya, Mozambique,Senegal
gen immigrat=0
recode immigrat 0=1 if v173!=.
recode immigrat 1=. if v104==96
**Côte d'Ivoire
gen immigrat=0
recode immigrat 0=1 if v173!=.
recode immigrat 0=. if v173==98
recode immigrat 1=. if v104==96
*Gabon
recode s123 1=0 2/max=1, gen(immigrat)
recode immigrat 1=. if v104==96

**Covariables
*age categorization
recode v012 15/19=1 20/29=2 30/39=3 40/49=4,gen(age_group)
*Age categorization for Gabon as it included women aged 15-64
recode v012 15/19=1 20/29=2 30/39=3 40/49=4 50/max=.,gen(age_group)
*Education level
clonevar educational=v106
*Household wealth in quintile
clonevar wealth_quintil=v190
*Marital status 
clonevar marital_status1=v502
*occupation
recode v717 1/2=1 3/96=2 98=.,gen(work_status)
*lab def work_status 0"not working" 1"professional/technical/managerial/clerical" 2"others"
*lab val work_status work_status

*BF religion
recode v130 5/max=4,gen(religions)
*lab def religion 1"Muslim" 2"Catholic" 3"Protestant" 4"Traditional/Animist/no religion"
*lab val religion religion
*CI religion
recode v130 96=4 4=6 6=4 97=4,gen(religions)
*lab def religion 1"Muslim" 2"Catholic" 3"Protestant" 4"Animist/no religion" 5"Other Christian religion" 6"Evangelical religion"
*lab val religion religion
*GA religion
recode v130 5=1 1=2 2=3 6/7=4 3/4=5 96=5,gen(religions)
*lab def religion 1"Muslim" 2"Catholic" 3"Protestant" 4"traditional/animist/no religion,none" 5"other"
*lab val religion religion
*GH religion
recode v130 7=1 1=2 2=3 4=5 6=5 5=6 8=4 95=4 96=4,gen(religions)
*lab def religion 1"Muslim" 2"Catholic" 3"Protestant/anglican" 4"Traditional/no religion" 5"Other Christian religion" 6"Pentecostal/Charismatic"
*lab val religion religion
*KE religion
recode v130 7=1 1=2 2=3 9=4 10=4 96=4 3=5 4=6 5=6 8=6,gen(religions)
*lab def religion 1"Muslim" 2"Catholic" 3"Protestant" 4"Traditional/Animist/no religion/other" 5"Evangelical churches" 6"African instituted churches/other"
*lab val religion religion
*MZ religion
recode  v130 2=1 1=2 5=3 4=5 96=4 6=4,gen(religions)
*lab def religion 1"Muslim" 2"Catholic" 3"Zion/anglican" 4"No religion/other" 5"Evangelical/Pentecostal"
*lab val religion religion
*SN religion
recode v130 3=. 4=.,gen(religions)
*lab def religion 1"Muslim" 2"Christian"
*lab val religion religion

*variables for weight (v005)
*country level variable (v000)
*region (v024)
*community(v021)
*stratum variable (v022)

*tranforming variable of region as string before pooling the data
decode v024,gen(regions)

*variables were kept on the data before pooling them using the following code
keep v000 v005 v012 v024 v021 v022 v484b v484a v781 v173 v104 cervical_var  breastc_var  hiv_testing  immigrat age_group educational wealth_quintil marital_status work_status religions regions 
* Just for Gabon as some variable names difer
keep s1326 s123 v000 v005 v012 v024 v021 v022 v781 v104 cervical_var  hiv_testing immigrat age_group educational wealth_quintil marital_status work_status religions regions 

*For data from Gabon women we kept women age 15 - 49
keep if v012<50 

* We use db append to pool all data
db append 
*some work_status have a category .a and they were transformed as missing
recode work_status .a=.
**Exclusion of observations in Kenya that information on the outcomes were not collected
drop if v000=="KE8" & (v484b==. | v484a==. | v781==.)

**destringing variable v000
encode v000,gen(country)

**Samples considered in logistic regression models analysis for each outcome
gen sample_cervical=1 if cervical_var!=. & immigrat!=.& age_group!=. & wealth_quintil!=. & educational!=. & marital_status!=. & work_status!=. & religions!=. & v012>29
gen sample_breast=1 if breastc_var!=. & immigrat!=. & age_group!=. & wealth_quintil!=. & educational!=. & marital_status!=. & work_status!=. & religions!=. & v012>39
gen sample_hiv=1 if hiv_testing!=. & immigrat!=. & age_group!=. & wealth_quintil!=. & educational!=. & marital_status!=. & work_status!=. & religions!=.


**Table 1
*Burkina_faso
ta immigrat if v000=="BF8",m
ta immigrat age_group if v000=="BF8",row chi
ta immigrat wealth_quintil if v000=="BF8",row chi
ta immigrat educational if v000=="BF8",row chi
ta immigrat marital_status if v000=="BF8",row chi
ta immigrat work_status if v000=="BF8",row chi
ta work_status if v000=="BF8",m
ta immigrat religions if v000=="BF8",row chi
*Cote d'Ivoire
ta immigrat if v000=="CI8",m
ta immigrat age_group if v000=="CI8",row chi
ta immigrat wealth_quintil if v000=="CI8",row chi
ta immigrat educational if v000=="CI8",row chi
ta immigrat marital_status if v000=="CI8",row chi
ta immigrat work_status if v000=="CI8",row chi
ta work_status if v000=="CI8",m
ta immigrat religions if v000=="CI8",row chi
*Gabon
ta immigrat if v000=="GA7",m
ta immigrat age_group if v000=="GA7",row chi
ta immigrat wealth_quintil if v000=="GA7",row chi
ta immigrat educational if v000=="GA7",row chi
ta immigrat marital_status if v000=="GA7",row chi
ta immigrat work_status if v000=="GA7",row chi
ta immigrat religions if v000=="GA7",row chi
*Ghana
ta immigrat if v000=="GH8",m
ta immigrat age_group if v000=="GH8",row chi
ta immigrat wealth_quintil if v000=="GH8",row chi
ta immigrat educational if v000=="GH8",row chi
ta immigrat marital_status if v000=="GH8",row chi
ta immigrat work_status if v000=="GH8",row chi
ta immigrat religions if v000=="GH8",row chi
*Kenya
ta immigrat if v000=="KE8",m
ta immigrat age_group if v000=="KE8",row chi
ta immigrat wealth_quintil if v000=="KE8",row chi
ta immigrat educational if v000=="KE8",row chi
ta immigrat marital_status if v000=="KE8",row chi
ta immigrat work_status if v000=="KE8",row chi
ta work_status if v000=="KE8" & hiv_testing!=.,m
ta immigrat religions if v000=="KE8",row chi
*Mozambique
ta immigrat if v000=="MZ8",m
ta immigrat age_group if v000=="MZ8",row chi
ta immigrat wealth_quintil if v000=="MZ8",row chi
ta immigrat educational if v000=="MZ8",row chi
ta immigrat marital_status if v000=="MZ8",row chi
ta immigrat work_status if v000=="MZ8",row chi
ta work_status if v000=="MZ8",m
ta immigrat religions if v000=="MZ8",row chi
*Senegal
ta immigrat if v000=="SN8",m
ta immigrat age_group if v000=="SN8",row chi
ta immigrat wealth_quintil if v000=="SN8",row chi
ta immigrat educational if v000=="SN8",row chi
ta immigrat marital_status if v000=="SN8",row chi
ta immigrat work_status if v000=="SN8",row chi
ta immigrat religions if v000=="SN8",row chi

**Table 2
*For hiv testing, we keep observations with valid information on this outcome in order to 
// in order to rescal the weights
keep if hiv_testing!=. 
*Generate weight for hiv testing
bysort v000: egen survey_weight=sum(v005)
egen n_surveys= nvals(v005)
gen sweight_s1=(v005/survey_weight)*(_N/n_surveys)
drop survey_weight n_surveys

gen weights=sweight_s1*1000

*Setting the individual weighting
svyset v021, strata(v022) || _n, weight(weights) singleunit(centered)

*Estimating the weighed prevalence of HIV testing by country
svy: ta hiv_testing immigrat if v000=="BF8"
svy: prop hiv_testing if immigrat==0 & v000=="BF8" 
svy: prop hiv_testing if immigrat==1 & v000=="BF8" 

svy: ta hiv_testing immigrat if v000=="CI8"
svy: prop hiv_testing if immigrat==0 & v000=="CI8" 
svy: prop hiv_testing if immigrat==1 & v000=="CI8" 

svy: ta hiv_testing immigrat if v000=="GA7"
svy: prop hiv_testing if immigrat==0 & v000=="GA7" 
svy: prop hiv_testing if immigrat==1 & v000=="GA7"

svy: ta hiv_testing immigrat if v000=="GH8"
svy: prop hiv_testing if immigrat==0 & v000=="GH8" 
svy: prop hiv_testing if immigrat==1 & v000=="GH8"

svy: ta hiv_testing immigrat if v000=="KE8"
svy: prop hiv_testing if immigrat==0 & v000=="KE8" 
svy: prop hiv_testing if immigrat==1 & v000=="KE8"

svy: ta hiv_testing immigrat if v000=="MZ8"
svy: prop hiv_testing if immigrat==0 & v000=="MZ8" 
svy: prop hiv_testing if immigrat==1 & v000=="MZ8"

svy: ta hiv_testing immigrat if v000=="SN8"
svy: prop hiv_testing if immigrat==0 & v000=="SN8" 
svy: prop hiv_testing if immigrat==1 & v000=="SN8"

*For breast cancer screening  (aged 40-49), we keep observations with valid information on this outcome 
// in order to rescal the weights
keep if breastc_var!=. & v012>39
*Generate weight for hiv testing
bysort v000: egen survey_weight=sum(v005)
egen n_surveys= nvals(v005)
gen sweight_s1=(v005/survey_weight)*(_N/n_surveys)
drop survey_weight n_surveys

gen weights=sweight_s1*1000

*Setting the individual weighting
svyset v021, strata(v022) || _n, weight(weights) singleunit(centered)

*Estimating the weighed prevalence of breast cancer screening by country
svy: ta breastc_var immigrat if v000=="BF8"
svy: prop breastc_var if immigrat==0 & v000=="BF8" 
svy: prop breastc_var if immigrat==1 & v000=="BF8" 

svy: ta breastc_var immigrat if v000=="CI8"
svy: prop breastc_var if immigrat==0 & v000=="CI8" 
svy: prop breastc_var if immigrat==1 & v000=="CI8" 

svy: ta breastc_var immigrat if v000=="GH8"
svy: prop breastc_var if immigrat==0 & v000=="GH8" 
svy: prop breastc_var if immigrat==1 & v000=="GH8"

svy: ta breastc_var immigrat if v000=="KE8"
svy: prop breastc_var if immigrat==0 & v000=="KE8" 
svy: prop breastc_var if immigrat==1 & v000=="KE8"

svy: ta breastc_var immigrat if v000=="MZ8"
svy: prop breastc_var if immigrat==0 & v000=="MZ8" 
svy: prop breastc_var if immigrat==1 & v000=="MZ8"

svy: ta breastc_var immigrat if v000=="SN8"
svy: prop breastc_var if immigrat==0 & v000=="SN8" 
svy: prop breastc_var if immigrat==1 & v000=="SN8"

*For cervical cancer screening  (aged 30-49), we keep observations with valid information on this outcome 
// in order to rescal the weights
keep if cervical_var!=. & v012>29
*Generate weight for hiv testing
bysort v000: egen survey_weight=sum(v005)
egen n_surveys= nvals(v005)
gen sweight_s1=(v005/survey_weight)*(_N/n_surveys)
drop survey_weight n_surveys

gen weights=sweight_s1*1000

*Setting the individual weighting
svyset v021, strata(v022) || _n, weight(weights) singleunit(centered)

*Estimating the weighed prevalence of breast cancer screening by country
svy: ta cervical_var immigrat if v000=="BF8"
svy: prop cervical_var if immigrat==0 & v000=="BF8" 
svy: prop cervical_var if immigrat==1 & v000=="BF8" 

svy: ta cervical_var immigrat if v000=="CI8"
svy: prop cervical_var if immigrat==0 & v000=="CI8" 
svy: prop cervical_var if immigrat==1 & v000=="CI8" 

svy: ta cervical_var immigrat if v000=="GA7"
svy: prop cervical_var if immigrat==0 & v000=="GA7" 
svy: prop cervical_var if immigrat==1 & v000=="GA7"

svy: ta cervical_var immigrat if v000=="GH8"
svy: prop cervical_var if immigrat==0 & v000=="GH8" 
svy: prop cervical_var if immigrat==1 & v000=="GH8"

svy: ta cervical_var immigrat if v000=="KE8"
svy: prop cervical_var if immigrat==0 & v000=="KE8" 
svy: prop cervical_var if immigrat==1 & v000=="KE8"

svy: ta cervical_var immigrat if v000=="MZ8"
svy: prop cervical_var if immigrat==0 & v000=="MZ8" 
svy: prop cervical_var if immigrat==1 & v000=="MZ8"

svy: ta cervical_var immigrat if v000=="SN8"
svy: prop cervical_var if immigrat==0 & v000=="SN8" 
svy: prop cervical_var if immigrat==1 & v000=="SN8"

*Screening for cancer and testing for HIV coverage in Figure 1
svy:prop hiv_testing if v000=="BF8"
svy:prop hiv_testing if v000=="CI8"
svy:prop hiv_testing if v000=="GA7"
svy:prop hiv_testing if v000=="GH8"
svy:prop hiv_testing if v000=="KE8"
svy:prop hiv_testing if v000=="MZ8"
svy:prop hiv_testing if v000=="SN8"
svy:prop hiv_testing

svy:prop cervical_var if v000=="BF8"
svy:prop cervical_var if v000=="CI8"
svy:prop cervical_var if v000=="GA7"
svy:prop cervical_var if v000=="GH8"
svy:prop cervical_var if v000=="KE8"
svy:prop cervical_var if v000=="MZ8"
svy:prop cervical_var if v000=="SN8"
svy:prop cervical_var

svy:prop breastc_var if v000=="BF8"
svy:prop breastc_var if v000=="CI8"
svy:prop breastc_var if v000=="GH8"
svy:prop breastc_var if v000=="KE8"
svy:prop breastc_var if v000=="MZ8"
svy:prop breastc_var if v000=="SN8"
svy:prop breastc_var

**Table 3
*null model
melogit breastc_var if sample_breast==1 [pw=weights] || region: || v021:,or
estat icc
*unadjusted model
melogit breastc_var immigrat##i.country if sample_breast==1 [pw=weights] || region: || v021:,or
lincom 1.immigrat + 1.immigrat#2.country,or
lincom 1.immigrat + 1.immigrat#4.country,or
lincom 1.immigrat + 1.immigrat#5.country,or
lincom 1.immigrat + 1.immigrat#6.country,or
lincom 1.immigrat + 1.immigrat#7.country,or
testparm immigrat#country
*adjusted model
melogit breastc_var immigrat##i.country v012 i.wealth_quintil i.educational i.marital_status i.work_status i.religions if sample_breast==1 [pw=weights] || region: || v021:,or
estat icc
lincom 1.immigrat + 1.immigrat#2.country,or
lincom 1.immigrat + 1.immigrat#4.country,or
lincom 1.immigrat + 1.immigrat#5.country,or
lincom 1.immigrat + 1.immigrat#6.country,or
lincom 1.immigrat + 1.immigrat#7.country,or
testparm immigrat#country

**Table 4
*null model
melogit cervical_var if sample_cervical==1 [pw=weights] || region: || v021:,or
estat icc
*unadjusted model
melogit cervical_var immigrat##i.country if sample_cervical==1 [pw=weights] || region: || v021:,or
lincom 1.immigrat + 1.immigrat#2.country,or
lincom 1.immigrat + 1.immigrat#3.country,or
lincom 1.immigrat + 1.immigrat#4.country,or
lincom 1.immigrat + 1.immigrat#5.country,or
lincom 1.immigrat + 1.immigrat#6.country,or
lincom 1.immigrat + 1.immigrat#7.country,or
testparm immigrat#country
*adjusted model
melogit cervical_var immigrat##i.country v012 i.wealth_quintil i.educational i.marital_status i.work_status i.religions if sample_cervical==1 [pw=weights] || region: || v021:,or
estat icc
lincom 1.immigrat + 1.immigrat#2.country,or
lincom 1.immigrat + 1.immigrat#3.country,or
lincom 1.immigrat + 1.immigrat#4.country,or
lincom 1.immigrat + 1.immigrat#5.country,or
lincom 1.immigrat + 1.immigrat#6.country,or
lincom 1.immigrat + 1.immigrat#7.country,or
testparm immigrat#country

**Table 5
*null model
melogit hiv_testing if sample_hiv==1 [pw=weights] || region: || v021:,or
estat icc
*unadjusted model
melogit hiv_testing immigrat##i.country if sample_hiv==1 [pw=weights] || region: || v021:,or
lincom 1.immigrat + 1.immigrat#2.country,or
lincom 1.immigrat + 1.immigrat#3.country,or
lincom 1.immigrat + 1.immigrat#4.country,or
lincom 1.immigrat + 1.immigrat#5.country,or
lincom 1.immigrat + 1.immigrat#6.country,or
lincom 1.immigrat + 1.immigrat#7.country,or
testparm immigrat#country
*adjusted model
melogit hiv_testing immigrat##i.country v012 i.wealth_quintil i.educational i.marital_status i.work_status i.religions if sample_hiv==1 [pw=weights] || region: || v021:,or
estat icc
lincom 1.immigrat + 1.immigrat#2.country,or
lincom 1.immigrat + 1.immigrat#3.country,or
lincom 1.immigrat + 1.immigrat#4.country,or
lincom 1.immigrat + 1.immigrat#5.country,or
lincom 1.immigrat + 1.immigrat#6.country,or
lincom 1.immigrat + 1.immigrat#7.country,or
testparm immigrat#country


bootstrap _b[1.immigrat#1.country], reps(1000) seed(12345): melogit breastc_var i.immigrat##i.country if sample_breast==1 || region: || v021:,or


**Supplementary materials code
**Table S1
keep if v012>29 
*Burkina_faso
ta immigrat if v000=="BF8",m
ta cervical_var if v000=="BF8",m
ta work_status if v000=="BF8",m
ta immigrat age_group if v000=="BF8" & sample_cervical==1,row chi
ta immigrat wealth_quintil if v000=="BF8" & sample_cervical==1,row chi
ta immigrat educational if v000=="BF8" & sample_cervical==1,row chi
ta immigrat marital_status if v000=="BF8" & sample_cervical==1,row chi
ta immigrat work_status if v000=="BF8" & sample_cervical==1,row chi
ta immigrat religions if v000=="BF8" & sample_cervical==1,row chi
*Cote d'Ivoire
ta immigrat if v000=="CI8",m
ta cervical_var if v000=="CI8",m
ta work_status if v000=="CI8",m
ta immigrat age_group if v000=="CI8" & sample_cervical==1,row chi
ta immigrat wealth_quintil if v000=="CI8" & sample_cervical==1,row chi
ta immigrat educational if v000=="CI8" & sample_cervical==1,row chi
ta immigrat marital_status if v000=="CI8" & sample_cervical==1,row chi
ta immigrat work_status if v000=="CI8" & sample_cervical==1,row chi
ta immigrat religions if v000=="CI8" & sample_cervical==1,row chi
*Gabon
ta immigrat if v000=="GA7" & sample_cervical==1,m
ta cervical_var if v000=="GA7" & sample_cervical==1,m
ta work_status if v000=="GA7" & sample_cervical==1,m
ta immigrat age_group if v000=="GA7" & sample_cervical==1,row chi
ta immigrat wealth_quintil if v000=="GA7" & sample_cervical==1,row chi
ta immigrat educational if v000=="GA7" & sample_cervical==1,row chi
ta immigrat marital_status if v000=="GA7" & sample_cervical==1,row chi
ta immigrat work_status if v000=="GA7" & sample_cervical==1,row chi
ta immigrat religions if v000=="GA7" & sample_cervical==1,row chi
*Ghana
ta immigrat if v000=="GH8",m
ta cervical_var if v000=="GH8",m
ta work_status if v000=="GH8",m
ta immigrat age_group if v000=="GH8" & sample_cervical==1,row chi
ta immigrat wealth_quintil if v000=="GH8" & sample_cervical==1,row chi
ta immigrat educational if v000=="GH8" & sample_cervical==1,row chi
ta immigrat marital_status if v000=="GH8" & sample_cervical==1,row chi
ta immigrat work_status if v000=="GH8" & sample_cervical==1,row chi
ta immigrat religions if v000=="GH8" & sample_cervical==1,row chi
*Kenya
ta immigrat if v000=="KE8",m
ta cervical_var if v000=="KE8",m
ta work_status if v000=="KE8",m
ta immigrat age_group if v000=="KE8" & sample_cervical==1,row chi
ta immigrat wealth_quintil if v000=="KE8" & sample_cervical==1,row chi
ta immigrat educational if v000=="KE8" & sample_cervical==1,row chi
ta immigrat marital_status if v000=="KE8" & sample_cervical==1,row chi
ta immigrat work_status if v000=="KE8" & sample_cervical==1,row chi
ta immigrat religions if v000=="KE8" & sample_cervical==1,row chi
*Mozambique
ta immigrat if v000=="MZ8",m
ta cervical_var if v000=="MZ8",m
ta work_status if v000=="MZ8",m
ta immigrat age_group if v000=="MZ8" & sample_cervical==1,row chi
ta immigrat wealth_quintil if v000=="MZ8" & sample_cervical==1,row chi
ta immigrat educational if v000=="MZ8" & sample_cervical==1,row chi
ta immigrat marital_status if v000=="MZ8" & sample_cervical==1,row chi
ta immigrat work_status if v000=="MZ8" & sample_cervical==1,row chi
ta immigrat religions if v000=="MZ8" & sample_cervical==1,row chi
*Senegal
ta immigrat if v000=="SN8",m
ta cervical_var if v000=="SN8",m
ta work_status if v000=="SN8",m
ta immigrat age_group if v000=="SN8" & sample_cervical==1,row chi
ta immigrat wealth_quintil if v000=="SN8" & sample_cervical==1,row chi
ta immigrat educational if v000=="SN8" & sample_cervical==1,row chi
ta immigrat marital_status if v000=="SN8" & sample_cervical==1,row chi
ta immigrat work_status if v000=="SN8" & sample_cervical==1,row chi
ta immigrat religions if v000=="SN8" & sample_cervical==1,row chi


**Table S2
keep if v012>39 
*Burkina_faso
ta immigrat if v000=="BF8",m
ta breastc_var if v000=="BF8",m
ta work_status if v000=="BF8",m
ta immigrat age_group if v000=="BF8" & sample_breast==1,row chi
ta immigrat wealth_quintil if v000=="BF8" & sample_breast==1,row chi
ta immigrat educational if v000=="BF8" & sample_breast==1,row chi
ta immigrat marital_status if v000=="BF8" & sample_breast==1,row chi
ta immigrat work_status if v000=="BF8" & sample_breast==1,row chi
ta immigrat religions if v000=="BF8" & sample_breast==1,row chi
*Cote d'Ivoire
ta immigrat if v000=="CI8",m
ta breastc_var if v000=="CI8",m
ta work_status if v000=="CI8",m
ta immigrat age_group if v000=="CI8" & sample_breast==1,row chi
ta immigrat wealth_quintil if v000=="CI8" & sample_breast==1,row chi
ta immigrat educational if v000=="CI8" & sample_breast==1,row chi
ta immigrat marital_status if v000=="CI8" & sample_breast==1,row chi
ta immigrat work_status if v000=="CI8" & sample_breast==1,row chi
ta immigrat religions if v000=="CI8" & sample_breast==1,row chi

*Ghana
ta immigrat if v000=="GH8",m
ta breastc_var if v000=="GH8",m
ta work_status if v000=="GH8",m
ta immigrat age_group if v000=="GH8" & sample_breast==1,row chi
ta immigrat wealth_quintil if v000=="GH8" & sample_breast==1,row chi
ta immigrat educational if v000=="GH8" & sample_breast==1,row chi
ta immigrat marital_status if v000=="GH8" & sample_breast==1,row chi
ta immigrat work_status if v000=="GH8" & sample_breast==1,row chi
ta immigrat religions if v000=="GH8" & sample_breast==1,row chi
*Kenya
ta immigrat if v000=="KE8",m
ta breastc_var if v000=="KE8",m
ta work_status if v000=="KE8",m
ta immigrat age_group if v000=="KE8" & sample_breast==1,row chi
ta immigrat wealth_quintil if v000=="KE8" & sample_breast==1,row chi
ta immigrat educational if v000=="KE8" & sample_breast==1,row chi
ta immigrat marital_status if v000=="KE8" & sample_breast==1,row chi
ta immigrat work_status if v000=="KE8" & sample_breast==1,row chi
ta immigrat religions if v000=="KE8" & sample_breast==1,row chi
*Mozambique
ta immigrat if v000=="MZ8",m
ta breastc_var if v000=="MZ8",m
ta work_status if v000=="MZ8",m
ta immigrat age_group if v000=="MZ8" & sample_breast==1,row chi
ta immigrat wealth_quintil if v000=="MZ8" & sample_breast==1,row chi
ta immigrat educational if v000=="MZ8" & sample_breast==1,row chi
ta immigrat marital_status if v000=="MZ8" & sample_breast==1,row chi
ta immigrat work_status if v000=="MZ8" & sample_breast==1,row chi
ta immigrat religions if v000=="MZ8" & sample_breast==1,row chi
*Senegal
ta immigrat if v000=="SN8",m
ta breastc_var if v000=="SN8",m
ta work_status if v000=="SN8",m
ta immigrat age_group if v000=="SN8" & sample_breast==1,row chi
ta immigrat wealth_quintil if v000=="SN8" & sample_breast==1,row chi
ta immigrat educational if v000=="SN8" & sample_breast==1,row chi
ta immigrat marital_status if v000=="SN8" & sample_breast==1,row chi
ta immigrat work_status if v000=="SN8" & sample_breast==1,row chi
ta immigrat religions if v000=="SN8" & sample_breast==1,row chi

