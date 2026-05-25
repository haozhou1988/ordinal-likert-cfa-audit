* Encoding: UTF-8.


* ### DATA PREPARATION ##
    
* Raw dataset name: '210707 - CEMOR data.sps'
    contains 645 lines of data.
    
* Repair qualtrics names
    Grouped questions only get a single name in qualtrics
    I now change these names to more easily identify these grouped questions as multiple questions.

* Removed test and empty responses (n = 62)
    Participants: 583.

* Checked progress and deleted participants that did not get to the questionnaire (n = 36)
    Participants: 547.

* Made all school names uniform 
    Number of schools participating: 18.

* Combined data with ‘reken en leesvaardigheid’ documents
    Added IN variable (initials) with initials of provided names (ID01)
    Cleaned ‘Lezen en rekenvaardigheid’ documents filenames
    Added variables: Mathtest, Mathdate, mathscore, readingtest, readingdate, readingscore
    To reflect order in excel files:.
SORT CASES BY ID02(A) ID03(A) IN(A).  
    * Manually linked ID variables (ID01-ID03) with initials in ‘reken en leesvaardigheid’ excels
    Manually added math and reading data from ‘Lezen en rekenvaardigheid’ documents
Notes:
    -  Missing data is coded ‘999’.

* Combining data from ethic forms 
    Added variables: DOB, MomLOB, MomEdu, DadLOB, DadEdu
    Manually added birth date and parental land of birth and educational level from consent forms.

* Calculating age from date of birth
    Using variable 'Recorded data' (the day they finished the questionnaire) as peildatum.
Compute Age = datediff(RecordedDate,DOB,'days') / 365.25.
EXECUTE.

* Fixing Qualtrics auto-scoring
    Automatic scoring of Kangoeroe exercises by qualtrics (KID_SC, SMART_SC, BRAIN_SC) did not take into account that most participants did not work on all levels of the kangoeroe exercises
    Participants that did not try a certain level should get a missing score instead of a zero (for zero correct exercises)
    To identify whether participants tried a certain level we check whether they gave an answer on the exercises of that level:.
COUNT KID = KI14.01 KI14.02 KI14.03 KI14.04 KI14.05 Ki14.06 KI14.07 Ki14.08 KI14.09 
    Ki14.10 KI14.11 Ki14.12 KI14.13 KI14.14 KI14.15 KI15.16 KI14.17 KI14.18 KI14.19 KI14.20 KI14.21 
    KI14.22 KI14.23 KI14.24 (1,2,3,4,5).
COUNT SMART = SM14.01 SM14.02 SM14.03 SM14.04 SM14.05 SM14.06 SM14.07 SM14.08 SM14.09 
    SM14.10 SM14.11 SM14.12 SM14.13 SM14.14 SM14.15 SM14.16 SM14.17 SM14.18 SM14.19 SM14.20 SM14.21 
    SM14.22 SM14.23 SM14.24  (1,2,3,4,5).
COUNT BRAIN = BR13.01 BR13.02 BR13.03 BR13.04 BR13.05 BR13.06 BR13.07 BR13.08 BR13.09 
    BR13.10 BR13.11 BR13.12 BR13.13 BR13.14 BR13.15 BR13.16 BR13.17 BR13.18 BR13.19 BR13.20 BR13.21 
    BR13.22 BR13.23 BR13.24 BR13.25 BR13.26 BR13.27 BR13.28 BR13.29 BR13.30 (1,2,3,4,5).
EXECUTE.
    * Changed scores of zero into missing if participant did not work on that level (had a count of 0).

* Adding relative scoring for kangoeroe opgaves.
Compute KID_SCR = KID_SC/KID*100.
Compute SMART_SCR = SMART_SC/SMART*100.
Compute BRAIN_SCR = BRAIN_SC/BRAIN*100.
EXECUTE.

*Making the dataset anomymous
Gave every school a number (SchoolID)
Gave every class (per teacher) a seperate number (ClassID)
Gave every participant a number (StudentID)
Removed school names, class names, and participants names and initials.

* Dataset now contains all available data and necessary variables
    New dataset name: '211001 - CEMOR data.sps'
    Contains 547 lines of data and 183 variables.


*                                  ## DESCRIPTIVE STATISTICS ##
    
* Histograms to check data range and look for outliers
    Refresher for Likert data: 1 is totally disagree, 5 is totally agree.
frequencies Age, Mathscore, Readingscore
/format notable
/histogram.
    * Nijmegen Oost: Math and Readingscores are not within CITO range         ## TODO CHECK with school ##


frequencies A5 A6 A7 A8 A9 A10 A11 A12 A13 A14 B2 B3 B4 B5 B6 B7 B8 B9 B10 B11 B12 B13 B14 B15 B16 B17 B18 B19 B20 B21 B22 
    B23 B24 B25 B26 B27 B28 B29 B30 B31 B32 B33 B34 B35 B36 B37 B38 B39 B40 B41 B42 B43 B44 B45 B46 B47 
    B48 B49 B50 B51 B52 B53 B54 B55 B56 B57 B58 KID_SC KID_SCR SMART_SC SMART_SCR BRAIN_SC  BRAIN_SCR
/format notable
/histogram.
    * No data problems spotted.


* ## INTERNAL CONSISTENCY ##
   
* For now I calculated cronbach's alfa just to get a first indication of internal consistency
    These will be replaced later with composite reliability (to be calculated later in Excel when CFA is conducted in lavaan).

* Closeness.
RELIABILITY
  /VARIABLES=A5 A7 A9
  /SCALE('ALL VARIABLES') ALL
  /MODEL=ALPHA
  /STATISTICS=DESCRIPTIVE SCALE CORR
  /SUMMARY=TOTAL.

* Conflict.
RELIABILITY
  /VARIABLES=A6 A8 A10
  /SCALE('ALL VARIABLES') ALL
  /MODEL=ALPHA
  /STATISTICS=DESCRIPTIVE SCALE CORR
  /SUMMARY=TOTAL.

*Closeness en conflict samen. Daarvoor eerst conflict omgeschaald.
RECODE A6 A8 A10 (5=1) (4=2) (2=4) (1=5).
EXECUTE.
RELIABILITY
  /VARIABLES= A5 A7 A9 A6 A8 A10
  /SCALE('ALL VARIABLES') ALL
  /MODEL=ALPHA
  /STATISTICS=DESCRIPTIVE SCALE CORR
  /SUMMARY=TOTAL.

*Self-efficacy.
RELIABILITY
  /VARIABLES=A11 A12 A13 A14
  /SCALE('ALL VARIABLES') ALL
  /MODEL=ALPHA
  /STATISTICS=DESCRIPTIVE SCALE CORR
  /SUMMARY=TOTAL.

*Demand.
RELIABILITY
  /VARIABLES=B2 B3 B6 B7 B9 B10
  /SCALE('ALL VARIABLES') ALL
  /MODEL=ALPHA
  /STATISTICS=DESCRIPTIVE SCALE CORR
  /SUMMARY=TOTAL.

* Effort.
RELIABILITY
  /VARIABLES=B4 B5 B8 B11
  /SCALE('ALL VARIABLES') ALL
  /MODEL=ALPHA
  /STATISTICS=DESCRIPTIVE SCALE CORR
  /SUMMARY=TOTAL.

* Extrinsic motivation.
RELIABILITY
  /VARIABLES=B12 B13 B16 B20
  /SCALE('ALL VARIABLES') ALL
  /MODEL=ALPHA
  /STATISTICS=DESCRIPTIVE SCALE CORR
  /SUMMARY=TOTAL.

* Identified motivation.
RELIABILITY
  /VARIABLES=B14 B17 B18 B21
  /SCALE('ALL VARIABLES') ALL
  /MODEL=ALPHA
  /STATISTICS=DESCRIPTIVE SCALE CORR
  /SUMMARY=TOTAL.

*Intrinsic motivation.
RELIABILITY
  /VARIABLES=B15 B19 B22
  /SCALE('ALL VARIABLES') ALL
  /MODEL=ALPHA
  /STATISTICS=DESCRIPTIVE SCALE CORR
  /SUMMARY=TOTAL.

* Anger.
RELIABILITY
  /VARIABLES=B23 B27 B31
  /SCALE('ALL VARIABLES') ALL
  /MODEL=ALPHA
  /STATISTICS=DESCRIPTIVE SCALE CORR
  /SUMMARY=TOTAL.

* Anxious.
RELIABILITY
  /VARIABLES=B24 B28 B32
  /SCALE('ALL VARIABLES') ALL
  /MODEL=ALPHA
  /STATISTICS=DESCRIPTIVE SCALE CORR
  /SUMMARY=TOTAL.

*Boredom.
RELIABILITY
  /VARIABLES=B25 B29 B33
  /SCALE('ALL VARIABLES') ALL
  /MODEL=ALPHA
  /STATISTICS=DESCRIPTIVE SCALE CORR
  /SUMMARY=TOTAL.

* Hopelessness.
RELIABILITY
  /VARIABLES=B26 B30 B34
  /SCALE('ALL VARIABLES') ALL
  /MODEL=ALPHA
  /STATISTICS=DESCRIPTIVE SCALE CORR
  /SUMMARY=TOTAL.

* Planning.
RELIABILITY
  /VARIABLES=B35 B36 B37 B38
  /SCALE('ALL VARIABLES') ALL
  /MODEL=ALPHA
  /STATISTICS=DESCRIPTIVE SCALE CORR
  /SUMMARY=TOTAL.

*Monitoring.
RELIABILITY
  /VARIABLES=B39 B40 B41 B42
  /SCALE('ALL VARIABLES') ALL
  /MODEL=ALPHA
  /STATISTICS=DESCRIPTIVE SCALE CORR
  /SUMMARY=TOTAL.

* Cognition control.
RELIABILITY
  /VARIABLES=B44 B45 B48 B51 B52
  /SCALE('ALL VARIABLES') ALL
  /MODEL=ALPHA
  /STATISTICS=DESCRIPTIVE SCALE CORR
  /SUMMARY=TOTAL.

* Emotion and motivation control.
RELIABILITY
  /VARIABLES=B46 B49 B50 B53 B54
  /SCALE('ALL VARIABLES') ALL
  /MODEL=ALPHA
  /STATISTICS=DESCRIPTIVE SCALE CORR
  /SUMMARY=TOTAL.

*Reflecting.
RELIABILITY
  /VARIABLES=B55 B56 B57 B58
  /SCALE('ALL VARIABLES') ALL
  /MODEL=ALPHA
  /STATISTICS=DESCRIPTIVE SCALE CORR
  /SUMMARY=TOTAL.


* ## FACTOR STRUCTURE ##
    
*    Factor structure is computed in Mplus.


* ## COMPUTING MEAN SCALE SCORES ##

*     Making mean scores of the self-regulation scales.
COMPUTE 
Plan_avg=MEAN(B35,B36,B37,B38).
EXECUTE.
COMPUTE 
Moni_avg=MEAN(B39, B40, B41, B42).
EXECUTE.
COMPUTE 
Con_c_avg=MEAN(B44, B45, B48, B51, B52).
EXECUTE.
COMPUTE 
Con_e_avg=MEAN(B46, B49, B50, B53, B54).
EXECUTE.
COMPUTE 
Refl_avg=MEAN(B55, B56, B57, B58).
EXECUTE.

*    Making mean scores of the other scales.
Compute
    Close_avg=MEAN(A5, A7, A9).
EXECUTE.
Compute
    Confl_avg=MEAN(A6, A8, A10).
EXECUTE.
Compute
    SE_avg=MEAN(A11, A12, A13, A14).
EXECUTE.
Compute
    Demand_avg=MEAN(B2, B3, B6, B7, B9, B10).
EXECUTE.
Compute
    Effort_avg=MEAN(B4, B5, B8, B11).
EXECUTE.
Compute
    Mot_ext_avg=MEAN(B12, B13, B16, B20).
EXECUTE.
Compute
    Mot_ide_avg=MEAN(B14, B17, B18, B21).
EXECUTE.
Compute
    Mot_intr_avg=MEAN(B15, B19, B22).
EXECUTE.
Compute
    Anger_avg=MEAN(B23, B27, B31).
EXECUTE.
Compute
    Anxi_avg=MEAN(B24, B28, B32).
EXECUTE.
Compute
    Bore_avg=MEAN(B25, B29, B33).
EXECUTE.
Compute
    Hopel_avg=MEAN(B26, B30, B34).
EXECUTE.

* ## CONVERGENT VALIDITY - CORRELATIONS ##

* Correlations between all mean scales.
  CORRELATIONS
  /VARIABLES=
  Close_avg Confl_avg 
  SE_avg   Demand_avg    Effort_avg 
  Mot_ext_avg Mot_ide_avg Mot_intr_avg 
  Anger_avg Anxi_avg Bore_avg Hopel_avg
  Plan_avg Moni_avg Con_c_avg Con_e_avg Refl_avg
  /PRINT=TWOTAIL NOSIG
  /MISSING=PAIRWISE.


*    Analysing convergent validity for WIZKID scores.
*    Select groep 5/6 data.
USE ALL.        
COMPUTE filter_$=(Groep  < 3).
VARIABLE LABELS filter_$ 'Groep  >= 3 (FILTER)'.
VALUE LABELS filter_$ 0 'Not Selected' 1 'Selected'.
FORMATS filter_$ (f1.0).
FILTER BY filter_$.
EXECUTE.

  CORRELATIONS
  /VARIABLES=KI_SCR 
  Close_avg Confl_avg 
  SE_avg   Demand_avg    Effort_avg 
  Mot_ext_avg Mot_ide_avg Mot_intr_avg 
  Anger_avg Anxi_avg Bore_avg Hopel_avg
  Plan_avg Moni_avg Con_c_avg Con_e_avg Refl_avg
  /PRINT=TWOTAIL NOSIG
  /MISSING=PAIRWISE.

*    Analysing convergent validity for WIZSMART scores.
*    Select groep 7/8 data.
USE ALL.
COMPUTE filter_$=(Groep  >= 3).
VARIABLE LABELS filter_$ 'Groep  >= 3 (FILTER)'.
VALUE LABELS filter_$ 0 'Not Selected' 1 'Selected'.
FORMATS filter_$ (f1.0).
FILTER BY filter_$.
EXECUTE.

CORRELATIONS
  /VARIABLES=SM_SCR 
  Close_avg Confl_avg 
  SE_avg   Demand_avg    Effort_avg 
  Mot_ext_avg Mot_ide_avg Mot_intr_avg 
  Anger_avg Anxi_avg Bore_avg Hopel_avg
  Plan_avg Moni_avg Con_c_avg Con_e_avg Refl_avg
  /PRINT=TWOTAIL NOSIG
  /MISSING=PAIRWISE.


*compared to CITO scores.
FILTER OFF.
USE ALL.
EXECUTE.
CORRELATIONS
  /VARIABLES=Mathscore 
  Close_avg Confl_avg 
  SE_avg   Demand_avg    Effort_avg 
  Mot_ext_avg Mot_ide_avg Mot_intr_avg 
  Anger_avg Anxi_avg Bore_avg Hopel_avg
  Plan_avg Moni_avg Con_c_avg Con_e_avg Refl_avg
  /PRINT=TWOTAIL NOSIG
  /MISSING=PAIRWISE.


* might be more informative to assess predictive validity using regression analyses.


* ## CONVERGENT VALIDITY - REGRESSIONS ##

* Select all data.
FILTER OFF.
USE ALL.
EXECUTE.

* WIZKID.
BOOTSTRAP
  /SAMPLING METHOD=SIMPLE
  /VARIABLES TARGET=KI_SCR INPUT=  Plan_avg Moni_avg Con_c_avg Con_e_avg Refl_avg  
  /CRITERIA CILEVEL=95 CITYPE=BCA  NSAMPLES=1000
  /MISSING USERMISSING=EXCLUDE.
REGRESSION
  /MISSING LISTWISE
  /STATISTICS COEFF OUTS R ANOVA
  /CRITERIA=PIN(.05) POUT(.10)
  /NOORIGIN 
  /DEPENDENT KI_SCR
  /METHOD=ENTER Plan_avg Moni_avg Con_c_avg Con_e_avg Refl_avg.

* WIZSMART.
BOOTSTRAP
  /SAMPLING METHOD=SIMPLE
  /VARIABLES TARGET=SM_SCR INPUT=  Plan_avg Moni_avg Con_c_avg Con_e_avg Refl_avg  
  /CRITERIA CILEVEL=95 CITYPE=BCA  NSAMPLES=1000
  /MISSING USERMISSING=EXCLUDE.
REGRESSION
  /MISSING LISTWISE
  /STATISTICS COEFF OUTS R ANOVA
  /CRITERIA=PIN(.05) POUT(.10)
  /NOORIGIN 
  /DEPENDENT SM_SCR
  /METHOD=ENTER Plan_avg Moni_avg Con_c_avg Con_e_avg Refl_avg.


* filtering out WIZMART made by groep 5/6 and redoing analysis.
USE ALL.
COMPUTE filter_$=(Groep  >= 3).
VARIABLE LABELS filter_$ 'Groep  >= 3 (FILTER)'.
VALUE LABELS filter_$ 0 'Not Selected' 1 'Selected'.
FORMATS filter_$ (f1.0).
FILTER BY filter_$.
EXECUTE.


BOOTSTRAP
  /SAMPLING METHOD=SIMPLE
  /VARIABLES TARGET=SM_SCR INPUT=  Plan_avg Moni_avg Con_c_avg Con_e_avg Refl_avg  
  /CRITERIA CILEVEL=95 CITYPE=BCA  NSAMPLES=1000
  /MISSING USERMISSING=EXCLUDE.
REGRESSION
  /MISSING LISTWISE
  /STATISTICS COEFF OUTS R ANOVA
  /CRITERIA=PIN(.05) POUT(.10)
  /NOORIGIN 
  /DEPENDENT SM_SCR
  /METHOD=ENTER Plan_avg Moni_avg Con_c_avg Con_e_avg Refl_avg.

* Select all data.
FILTER OFF.
USE ALL.
EXECUTE.

* CITO.
BOOTSTRAP
  /SAMPLING METHOD=SIMPLE
  /VARIABLES TARGET=Mathscore INPUT=  Plan_avg Moni_avg Con_c_avg Con_e_avg Refl_avg  
  /CRITERIA CILEVEL=95 CITYPE=BCA  NSAMPLES=1000
  /MISSING USERMISSING=EXCLUDE.
REGRESSION
  /MISSING LISTWISE
  /STATISTICS COEFF OUTS R ANOVA
  /CRITERIA=PIN(.05) POUT(.10)
  /NOORIGIN 
  /DEPENDENT Mathscore
  /METHOD=ENTER Plan_avg Moni_avg Con_c_avg Con_e_avg Refl_avg.

*    We also look at CITO split per 5/6 and 7/8 to see if the scores mimic that of the kangoeroe exercises.
*    Select groep 5/6 data.
USE ALL.        
COMPUTE filter_$=(Groep  < 3).
VARIABLE LABELS filter_$ 'Groep  >= 3 (FILTER)'.
VALUE LABELS filter_$ 0 'Not Selected' 1 'Selected'.
FORMATS filter_$ (f1.0).
FILTER BY filter_$.
EXECUTE.

* CITO 5/6.
BOOTSTRAP
  /SAMPLING METHOD=SIMPLE
  /VARIABLES TARGET=Mathscore INPUT=  Plan_avg Moni_avg Con_c_avg Con_e_avg Refl_avg  
  /CRITERIA CILEVEL=95 CITYPE=BCA  NSAMPLES=1000
  /MISSING USERMISSING=EXCLUDE.
REGRESSION
  /MISSING LISTWISE
  /STATISTICS COEFF OUTS R ANOVA
  /CRITERIA=PIN(.05) POUT(.10)
  /NOORIGIN 
  /DEPENDENT Mathscore
  /METHOD=ENTER Plan_avg Moni_avg Con_c_avg Con_e_avg Refl_avg.

*    Select groep 7/8 data.
USE ALL.
COMPUTE filter_$=(Groep  >= 3).
VARIABLE LABELS filter_$ 'Groep  >= 3 (FILTER)'.
VALUE LABELS filter_$ 0 'Not Selected' 1 'Selected'.
FORMATS filter_$ (f1.0).
FILTER BY filter_$.
EXECUTE.

* CITO 7/8.
BOOTSTRAP
  /SAMPLING METHOD=SIMPLE
  /VARIABLES TARGET=Mathscore INPUT=  Plan_avg Moni_avg Con_c_avg Con_e_avg Refl_avg  
  /CRITERIA CILEVEL=95 CITYPE=BCA  NSAMPLES=1000
  /MISSING USERMISSING=EXCLUDE.
REGRESSION
  /MISSING LISTWISE
  /STATISTICS COEFF OUTS R ANOVA
  /CRITERIA=PIN(.05) POUT(.10)
  /NOORIGIN 
  /DEPENDENT Mathscore
  /METHOD=ENTER Plan_avg Moni_avg Con_c_avg Con_e_avg Refl_avg.



* ## TRYING TO BETTER UNDERSTAND THESE REGRESSION RESULTS ##

*   We see an unexpected negative relationship between math results and planning and reflection. 
*   Children with higher math scores report having used less planning and reflection strategies. 
*   We now look a bit more exploratively in the data to see if we can find clues to better understand this negative relationship.


* PLAFOND EFFECT.
* Mogelijke verklaring: Er was een plafond effect. De goede rekenaars hebben helemaal niet gereguleerd. Dit vertekend 
* Testen door: 
    a) een scatterplot te bekijken, 
    b) de regressies opnieuw uit te voeren maar dan zonder de best presterende kinderen (kinderen met 85% of meer correct) en 
    c) nogmaals maar dan zonder de kinderen die de opdrachten te makkelijk vonden (demand schaalscore > 4.5).

* SCATTERPLOTS
* Scatterplot planning x WizKID.
GGRAPH
  /GRAPHDATASET NAME="graphdataset" VARIABLES=KI_SCR Plan_avg MISSING=LISTWISE REPORTMISSING=NO
  /GRAPHSPEC SOURCE=INLINE
  /FITLINE TOTAL=YES SUBGROUP=NO.
BEGIN GPL
  SOURCE: s=userSource(id("graphdataset"))
  DATA: KI_SCR=col(source(s), name("KI_SCR"))
  DATA: Plan_avg=col(source(s), name("Plan_avg"))
  GUIDE: axis(dim(1), label("WizKID relative score (percentage of attempted exercises that was ",
    "correct)"))
  GUIDE: axis(dim(2), label("ZRL planning schaalscore"))
  GUIDE: text.title(label("Scatter Plot of ZRL planning schaalscore by WizKID relative score ",
    "(percentage of attempted exercises that was correct)"))
  ELEMENT: point(position(KI_SCR*Plan_avg))
END GPL.

* Scatterplot reflecting x WizKID.
GGRAPH
  /GRAPHDATASET NAME="graphdataset" VARIABLES=KI_SCR Refl_avg MISSING=LISTWISE REPORTMISSING=NO
  /GRAPHSPEC SOURCE=INLINE
  /FITLINE TOTAL=YES SUBGROUP=NO.
BEGIN GPL
  SOURCE: s=userSource(id("graphdataset"))
  DATA: KI_SCR=col(source(s), name("KI_SCR"))
  DATA: Refl_avg=col(source(s), name("Refl_avg"))
  GUIDE: axis(dim(1), label("WizKID relative score (percentage of attempted exercises that was ",
    "correct)"))
  GUIDE: axis(dim(2), label("ZRL reflection schaalscore"))
  GUIDE: text.title(label("Scatter Plot of ZRL reflection schaalscore by WizKID relative score ",
    "(percentage of attempted exercises that was correct)"))
  ELEMENT: point(position(KI_SCR*Refl_avg))
END GPL.

* Scatterplot planning x demand.
GGRAPH
  /GRAPHDATASET NAME="graphdataset" VARIABLES=Demand_avg Plan_avg MISSING=LISTWISE REPORTMISSING=NO
  /GRAPHSPEC SOURCE=INLINE
  /FITLINE TOTAL=YES SUBGROUP=NO.
BEGIN GPL
  SOURCE: s=userSource(id("graphdataset"))
  DATA: Demand_avg=col(source(s), name("Demand_avg"))
  DATA: Plan_avg=col(source(s), name("Plan_avg"))
  GUIDE: axis(dim(1), label("Demand schaalschore (Ik vond de opgaves moeilijk)"))
  GUIDE: axis(dim(2), label("ZRL planning schaalscore"))
  GUIDE: text.title(label("Scatter Plot of ZRL planning schaalscore by Demand schaalschore (Ik ",
    "vond de opgaves moeilijk)"))
  ELEMENT: point(position(Demand_avg*Plan_avg))
END GPL.

* Scatterplot reflecting x demand.
GGRAPH
  /GRAPHDATASET NAME="graphdataset" VARIABLES=Demand_avg Refl_avg MISSING=LISTWISE REPORTMISSING=NO
  /GRAPHSPEC SOURCE=INLINE
  /FITLINE TOTAL=YES SUBGROUP=NO.
BEGIN GPL
  SOURCE: s=userSource(id("graphdataset"))
  DATA: Demand_avg=col(source(s), name("Demand_avg"))
  DATA: Refl_avg=col(source(s), name("Refl_avg"))
  GUIDE: axis(dim(1), label("Demand schaalschore (Ik vond de opgaves moeilijk)"))
  GUIDE: axis(dim(2), label("ZRL reflection schaalscore"))
  GUIDE: text.title(label("Scatter Plot of ZRL reflection schaalscore by Demand schaalschore (Ik ",
    "vond de opgaves moeilijk)"))
  ELEMENT: point(position(Demand_avg*Refl_avg))
END GPL.

* REGRESSIES ZONDER HOOGPRESTEERDERS
* Select all data.
FILTER OFF.
USE ALL.
EXECUTE.

* Filtering out highest performing children (above 85% correct).
USE ALL.
COMPUTE filter_$=(KI_SCR <85).
VARIABLE LABELS filter_$ 'KI_SCR <85 (FILTER)'.
VALUE LABELS filter_$ 0 'Not Selected' 1 'Selected'.
FORMATS filter_$ (f1.0).
FILTER BY filter_$.
EXECUTE.
  
* WIZKID.
BOOTSTRAP
  /SAMPLING METHOD=SIMPLE
  /VARIABLES TARGET=KI_SCR INPUT=  Plan_avg Moni_avg Con_c_avg Con_e_avg Refl_avg  
  /CRITERIA CILEVEL=95 CITYPE=BCA  NSAMPLES=1000
  /MISSING USERMISSING=EXCLUDE.
REGRESSION
  /MISSING LISTWISE
  /STATISTICS COEFF OUTS R ANOVA
  /CRITERIA=PIN(.05) POUT(.10)
  /NOORIGIN 
  /DEPENDENT KI_SCR
  /METHOD=ENTER Plan_avg Moni_avg Con_c_avg Con_e_avg Refl_avg.

* Now for WizSMART.
* Filtering out groep 5/6 children AND removing highest performing children.
USE ALL.
COMPUTE filter_$=(SM_SCR <85  & Groep  >= 3).
VARIABLE LABELS filter_$ 'KI_SCR <85  & Groep  >= 3 (FILTER)'.
VALUE LABELS filter_$ 0 'Not Selected' 1 'Selected'.
FORMATS filter_$ (f1.0).
FILTER BY filter_$.
EXECUTE.

* WIZSMART.
BOOTSTRAP
  /SAMPLING METHOD=SIMPLE
  /VARIABLES TARGET=SM_SCR INPUT=  Plan_avg Moni_avg Con_c_avg Con_e_avg Refl_avg  
  /CRITERIA CILEVEL=95 CITYPE=BCA  NSAMPLES=1000
  /MISSING USERMISSING=EXCLUDE.
REGRESSION
  /MISSING LISTWISE
  /STATISTICS COEFF OUTS R ANOVA
  /CRITERIA=PIN(.05) POUT(.10)
  /NOORIGIN 
  /DEPENDENT SM_SCR
  /METHOD=ENTER Plan_avg Moni_avg Con_c_avg Con_e_avg Refl_avg.



* REGRESSIES MET ALLEEN MEDIUM-HOGE DEMAND
* Select all data.
FILTER OFF.
USE ALL.
EXECUTE.

* Filtering out children who thought the exercises were easy.
USE ALL.
COMPUTE filter_$=(Demand_avg  > 2).
VARIABLE LABELS filter_$ 'Demand_avg  > 2 (FILTER)'.
VALUE LABELS filter_$ 0 'Not Selected' 1 'Selected'.
FORMATS filter_$ (f1.0).
FILTER BY filter_$.
EXECUTE.
  
* WIZKID.
BOOTSTRAP
  /SAMPLING METHOD=SIMPLE
  /VARIABLES TARGET=KI_SCR INPUT=  Plan_avg Moni_avg Con_c_avg Con_e_avg Refl_avg  
  /CRITERIA CILEVEL=95 CITYPE=BCA  NSAMPLES=1000
  /MISSING USERMISSING=EXCLUDE.
REGRESSION
  /MISSING LISTWISE
  /STATISTICS COEFF OUTS R ANOVA
  /CRITERIA=PIN(.05) POUT(.10)
  /NOORIGIN 
  /DEPENDENT KI_SCR
  /METHOD=ENTER Plan_avg Moni_avg Con_c_avg Con_e_avg Refl_avg.

* Now for WizSMART.
* Filtering out groep 5/6 children AND children who thought the exercises were easy.
USE ALL.
COMPUTE filter_$=(Demand_avg  > 2  & Groep  >= 3).
VARIABLE LABELS filter_$ 'KI_SCR <85  & Groep  >= 3 (FILTER)'.
VALUE LABELS filter_$ 0 'Not Selected' 1 'Selected'.
FORMATS filter_$ (f1.0).
FILTER BY filter_$.
EXECUTE.

* WIZSMART.
BOOTSTRAP
  /SAMPLING METHOD=SIMPLE
  /VARIABLES TARGET=SM_SCR INPUT=  Plan_avg Moni_avg Con_c_avg Con_e_avg Refl_avg  
  /CRITERIA CILEVEL=95 CITYPE=BCA  NSAMPLES=1000
  /MISSING USERMISSING=EXCLUDE.
REGRESSION
  /MISSING LISTWISE
  /STATISTICS COEFF OUTS R ANOVA
  /CRITERIA=PIN(.05) POUT(.10)
  /NOORIGIN 
  /DEPENDENT SM_SCR
  /METHOD=ENTER Plan_avg Moni_avg Con_c_avg Con_e_avg Refl_avg.




* REGRESSIES MET MOTIVATIE EN EMOTIESCHALEN.
* Select all data.
FILTER OFF.
USE ALL.
EXECUTE.

* External motivation.
BOOTSTRAP
  /SAMPLING METHOD=SIMPLE
  /VARIABLES TARGET=Mot_ext_avg INPUT=  Plan_avg Moni_avg Con_c_avg Con_e_avg Refl_avg  
  /CRITERIA CILEVEL=95 CITYPE=BCA  NSAMPLES=1000
  /MISSING USERMISSING=EXCLUDE.
REGRESSION
  /MISSING LISTWISE
  /STATISTICS COEFF OUTS R ANOVA
  /CRITERIA=PIN(.05) POUT(.10)
  /NOORIGIN 
  /DEPENDENT Mot_ext_avg
  /METHOD=ENTER Plan_avg Moni_avg Con_c_avg Con_e_avg Refl_avg.


* Identified motivation.
BOOTSTRAP
  /SAMPLING METHOD=SIMPLE
  /VARIABLES TARGET=Mot_ide_avg INPUT=  Plan_avg Moni_avg Con_c_avg Con_e_avg Refl_avg  
  /CRITERIA CILEVEL=95 CITYPE=BCA  NSAMPLES=1000
  /MISSING USERMISSING=EXCLUDE.
REGRESSION
  /MISSING LISTWISE
  /STATISTICS COEFF OUTS R ANOVA
  /CRITERIA=PIN(.05) POUT(.10)
  /NOORIGIN 
  /DEPENDENT Mot_ide_avg
  /METHOD=ENTER Plan_avg Moni_avg Con_c_avg Con_e_avg Refl_avg.

* Intrinsic motivation.
BOOTSTRAP
  /SAMPLING METHOD=SIMPLE
  /VARIABLES TARGET=Mot_intr_avg INPUT=  Plan_avg Moni_avg Con_c_avg Con_e_avg Refl_avg  
  /CRITERIA CILEVEL=95 CITYPE=BCA  NSAMPLES=1000
  /MISSING USERMISSING=EXCLUDE.
REGRESSION
  /MISSING LISTWISE
  /STATISTICS COEFF OUTS R ANOVA
  /CRITERIA=PIN(.05) POUT(.10)
  /NOORIGIN 
  /DEPENDENT Mot_intr_avg
  /METHOD=ENTER Plan_avg Moni_avg Con_c_avg Con_e_avg Refl_avg.

* Anger.
BOOTSTRAP
  /SAMPLING METHOD=SIMPLE
  /VARIABLES TARGET=Anger_avg INPUT=  Plan_avg Moni_avg Con_c_avg Con_e_avg Refl_avg  
  /CRITERIA CILEVEL=95 CITYPE=BCA  NSAMPLES=1000
  /MISSING USERMISSING=EXCLUDE.
REGRESSION
  /MISSING LISTWISE
  /STATISTICS COEFF OUTS R ANOVA
  /CRITERIA=PIN(.05) POUT(.10)
  /NOORIGIN 
  /DEPENDENT Anger_avg
  /METHOD=ENTER Plan_avg Moni_avg Con_c_avg Con_e_avg Refl_avg.

* Anxiousness.
BOOTSTRAP
  /SAMPLING METHOD=SIMPLE
  /VARIABLES TARGET=Anxi_avg INPUT=  Plan_avg Moni_avg Con_c_avg Con_e_avg Refl_avg  
  /CRITERIA CILEVEL=95 CITYPE=BCA  NSAMPLES=1000
  /MISSING USERMISSING=EXCLUDE.
REGRESSION
  /MISSING LISTWISE
  /STATISTICS COEFF OUTS R ANOVA
  /CRITERIA=PIN(.05) POUT(.10)
  /NOORIGIN 
  /DEPENDENT Anxi_avg
  /METHOD=ENTER Plan_avg Moni_avg Con_c_avg Con_e_avg Refl_avg.

* Boredom.
BOOTSTRAP
  /SAMPLING METHOD=SIMPLE
  /VARIABLES TARGET=Bore_avg INPUT=  Plan_avg Moni_avg Con_c_avg Con_e_avg Refl_avg  
  /CRITERIA CILEVEL=95 CITYPE=BCA  NSAMPLES=1000
  /MISSING USERMISSING=EXCLUDE.
REGRESSION
  /MISSING LISTWISE
  /STATISTICS COEFF OUTS R ANOVA
  /CRITERIA=PIN(.05) POUT(.10)
  /NOORIGIN 
  /DEPENDENT Bore_avg
  /METHOD=ENTER Plan_avg Moni_avg Con_c_avg Con_e_avg Refl_avg.

* Hopelessness.
BOOTSTRAP
  /SAMPLING METHOD=SIMPLE
  /VARIABLES TARGET=Hopel_avg INPUT=  Plan_avg Moni_avg Con_c_avg Con_e_avg Refl_avg  
  /CRITERIA CILEVEL=95 CITYPE=BCA  NSAMPLES=1000
  /MISSING USERMISSING=EXCLUDE.
REGRESSION
  /MISSING LISTWISE
  /STATISTICS COEFF OUTS R ANOVA
  /CRITERIA=PIN(.05) POUT(.10)
  /NOORIGIN 
  /DEPENDENT Hopel_avg
  /METHOD=ENTER Plan_avg Moni_avg Con_c_avg Con_e_avg Refl_avg.



* MULTILEVEL AANPAK.

* ICC CONTROLEREN (voor alle math ability variabelen doen en voor emotie en motivatie). (level 2 var gedeeld door totale variantie)
* even kijken of het bij alle variabelen groupID is of dat het verschilt.

MIXED KI_SCR 
  /FIXED= | SSTYPE(3)
  /METHOD=ML
  /PRINT=SOLUTION
.
MIXED KI_SCR 
  /FIXED= | SSTYPE(3)
  /METHOD=ML
  /PRINT=SOLUTION
  /RANDOM=INTERCEPT | SUBJECT(ClassID) COVTYPE(VC).

MIXED KI_SCR 
  /FIXED= | SSTYPE(3)
  /METHOD=ML
  /PRINT=SOLUTION
  /RANDOM=INTERCEPT | SUBJECT(SchoolID) COVTYPE(VC).

MIXED KI_SCR 
  /FIXED= | SSTYPE(3)
  /METHOD=ML
  /PRINT=SOLUTION
  /RANDOM=INTERCEPT | SUBJECT(ClassID) COVTYPE(VC)
  /RANDOM=INTERCEPT | SUBJECT(SchoolID) COVTYPE(VC).

* MULTILEVEL ANALYSES.
MIXED KI_SCR WITH Plan_avg Moni_avg Con_c_avg Con_e_avg Refl_avg
  /FIXED= Plan_avg Moni_avg Con_c_avg Con_e_avg Refl_avg | SSTYPE(3)
  /METHOD=REML
  /PRINT=SOLUTION
  /RANDOM=INTERCEPT | SUBJECT(SchoolID) COVTYPE(VC)
 .

* Estimates, std error, en sig rapporteren.
* Variantie level 1 (lln) en level 2 (school) rapporteren.

