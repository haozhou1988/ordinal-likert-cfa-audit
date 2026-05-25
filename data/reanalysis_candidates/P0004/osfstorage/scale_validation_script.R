#set path to your R-libraries if necessary 
.libPaths("[Specify the drive name]:/[set path here]") #specify the path where your R-library is located, remove the square brackets

#install R packages
install.packages("foreign")
install.packages("dplyr")
#install.packages("lavaan")
#install.packages("semTools")
#install developer editions of these packages instead
install.packages("lavaan", repos = "http://www.da.ugent.be", type = "source")
devtools::install_github("simsem/semTools/semTools", force = TRUE)

#load R packages
library(lavaan)
library(foreign)
library(dplyr)
library(semTools)

#read in data (spss-file)
data <- read.spss("[Specify the drive name]:/[set path here]/scale_validation_data.sav", 
header=TRUE, to.data.frame=T, use.value.labels=F)

#inspect data
head (data)

#create dummy variable for sex (0=man, 1=woman, the statement "diverse" is coded as missing)
data$sex_new<-data$sex-1
data$sex_new[data$sex_new==2]<-NA


#---------------------------------------------------------------------------------------
#reliability and measurement invariance (hypothesis 1) 
# seperate single factor models for each factor
#---------------------------------------------------------------------------------------
  
#Construct 1: Beliefs regarding the appropriate role of religion in the school context (context-related beliefs)

context<-'
context=~context1+context2+context3+context4
'
fitcontext <- cfa(context, data=data, estimator="MLR", missing="fiml")
summary(fitcontext, fit.measures = T, standardize=T)
mi<-modindices(fitcontext, sort=T, standardized=T, minimum.value=3.84)
mi[mi$op == "~~",]
standardizedSolution (fitcontext) 
#----------------------------------------------------------------------------------------
  
#Construct 2: Beliefs regarding the appropriate role of individual teachers' religiosity (person-related beliefs)

indiv <-'
indiv=~indiv1+indiv2+indiv3+indiv4
'
fitindiv <- cfa(indiv, data=data, estimator="MLR", missing="fiml")
summary(fitindiv, fit.measures = T, standardize=T)
mi<-modindices(fitindiv, sort=T, standardized=T, minimum.value=3.84)
mi[mi$op == "~~",]
standardizedSolution(fitindiv)

#with residual correlation of indiv1 with indiv3
indiv <-'
indiv=~indiv1+indiv2+indiv3+indiv4
indiv1~~indiv3
'
fitindiv <- cfa(indiv, data=data, estimator="MLR", missing="fiml")
summary(fitindiv, fit.measures = T, standardize=T)
mi<-modindices(fitindiv, sort=T, standardized=T, minimum.value=3.84)
mi[mi$op == "~~",]
standardizedSolution(fitindiv)
#----------------------------------------------------------------------------------------
  
#Construct 3: Centrality of Religiosity Scale (CRS)

crs<-'
crs=~prayer+service+refl1+refl2+exp1+exp2+ideol1+ideol2
'
fitcrs <- cfa(crs, data=data, estimator="MLR", missing="fiml")
summary(fitcrs, fit.measures = T, standardize=T)
mi<-modindices(fitcrs, sort=T, standardized=T, minimum.value=3.84)
mi[mi$op == "~~",]
standardizedSolution(fitcrs)

#with residual correlations
crs<-'
crs=~prayer+service+refl1+refl2+exp1+exp2+ideol1+ideol2
refl1~~refl2
exp1~~exp2
ideol1~~ideol2
'
fitcrs <- cfa(crs, data=data, estimator="MLR", missing="fiml")
summary(fitcrs, fit.measures = T, standardize=T)
mi<-modindices(fitcrs , sort=T, standardized=T, minimum.value=3.84)
mi[mi$op == "~~",]
standardizedSolution(fitcrs)
#---------------------------------------------------------------------------------------
  
#Three-factor model (+reliability)

icr <-'
indiv=~indiv1+indiv2+indiv3+indiv4
indiv1~~indiv3
context=~context1+context2+context3+context4
crs=~prayer+service+refl1+refl2+exp1+exp2+ideol1+ideol2
refl1~~refl2
exp1~~exp2
ideol1~~ideol2
'
fiticr <- cfa(icr, data=data, estimator="MLR", missing="fiml")
summary(fiticr, fit.measures = T, standardize=T, rsquare=TRUE)
mi<-modindices(fiticr, sort=T, standardized=T, minimum.value=3.84)
mi[mi$op == "~~",]
mi[mi$op == "=~",]
standardizedSolution (fiticr)
reliability (fiticr)

#MIMIC modeling to check measurement invariance of indicator intercepts regarding gender

icr <-'
indiv=~indiv1+indiv2+indiv3+indiv4
indiv1~~indiv3
context=~context1+context2+context3+context4
crs=~prayer+service+refl1+refl2+exp1+exp2+ideol1+ideol2
refl1~~refl2
exp1~~exp2
ideol1~~ideol2

#MIMIC modeling SEX (male, female)
SEX=~sex_new
'
fiticr <- cfa(icr, data=data, estimator="MLR", missing="fiml")
summary(fiticr, fit.measures = T, standardize=T)
mi<-modindices(fiticr , sort=T, standardized=T, minimum.value=3.84)
mi[mi$op == "~~",]
mi[mi$op == "=~",]
standardizedSolution (fiticr)
#---------------------------------------------------------------------------------------
  
#Dicriminant validity (hypothesis 2)
#R² for each of the constructs to calculate tolerance/VIF

r2c <-'
indiv=~indiv1+indiv2+indiv3+indiv4
indiv1~~indiv3
context=~context1+context2+context3+context4
crs=~prayer+service+refl1+refl2+exp1+exp2+ideol1+ideol2
refl1~~refl2
exp1~~exp2
ideol1~~ideol2

context~indiv+crs
'
fitr2c <- sem(r2c, data=data, estimator="MLR", missing="fiml")
summary(fitr2c, fit.measures = T, standardize=T, rsquare=TRUE)
standardizedSolution (fitr2c)

r2p <-'
indiv=~indiv1+indiv2+indiv3+indiv4
indiv1~~indiv3
context=~context1+context2+context3+context4
crs=~prayer+service+refl1+refl2+exp1+exp2+ideol1+ideol2
refl1~~refl2
exp1~~exp2
ideol1~~ideol2

indiv~context+crs
'
fitr2p <- sem(r2p, data=data, estimator="MLR", missing="fiml")
summary(fitr2p, fit.measures = T, standardize=T, rsquare=TRUE)
standardizedSolution (fitr2p)

r2crs <-'
indiv=~indiv1+indiv2+indiv3+indiv4
indiv1~~indiv3
context=~context1+context2+context3+context4
crs=~prayer+service+refl1+refl2+exp1+exp2+ideol1+ideol2
refl1~~refl2
exp1~~exp2
ideol1~~ideol2

crs~context+indiv
'
fitr2crs <- sem(r2crs, data=data, estimator="MLR", missing="fiml")
summary(fitr2crs, fit.measures = T, standardize=T, rsquare=TRUE)
standardizedSolution (fitr2crs)

#Two-factor models  
#religiosity/context-related beliefs and person-related beliefs 

mod1 <-'
f1=~prayer+service+refl1+refl2+exp1+exp2+ideol1+ideol2+
	context1+context2+context3+context4
refl1~~refl2
exp1~~exp2
ideol1~~ideol2
f2=~indiv1+indiv2+indiv3+indiv4
indiv1~~indiv3
'
fitmod1 <- cfa(mod1, data=data, estimator="MLR", missing="fiml")
summary(fitmod1, fit.measures = T, standardize=T)
mi<-modindices(fitmod1, sort=T, standardized=T, minimum.value=3.84)
mi[mi$op == "~~",]
mi[mi$op == "=~",]
standardizedSolution (fitmod1)
reliability (fitmod1)

#religiosity/person-related beliefs and context-related beliefs

mod2 <-'
f1=~prayer+service+refl1+refl2+exp1+exp2+ideol1+ideol2+
	indiv1+indiv2+indiv3+indiv4
	indiv1~~indiv3
	refl1~~refl2
	exp1~~exp2
	ideol1~~ideol2
f2=~context1+context2+context3+context4
'
fitmod2 <- cfa(mod2, data=data, estimator="MLR", missing="fiml")
summary(fitmod2, fit.measures = T, standardize=T)
mi<-modindices(fitmod2, sort=T, standardized=T, minimum.value=3.84)
mi[mi$op == "~~",]
mi[mi$op == "=~",]
standardizedSolution (fitmod2)
reliability (fitmod2)

#person-related beliefs/context-related beliefs and religiosity

mod3<-'
f1=~context1+context2+context3+context4+
	indiv1+indiv2+indiv3+indiv4
	indiv1~~indiv3
f2=~prayer+service+refl1+refl2+exp1+exp2+ideol1+ideol2
	refl1~~refl2
	exp1~~exp2
	ideol1~~ideol2
'
fitmod3 <- cfa(mod3, data=data, estimator="MLR", missing="fiml")
summary(fitmod3, fit.measures = T, standardize=T)
mi<-modindices(fitmod3, sort=T, standardized=T, minimum.value=3.84)
mi[mi$op == "~~",]
mi[mi$op == "=~",]
standardizedSolution (fitmod3)
reliability (fitmod3)
#---------------------------------------------------------------------------------------------------
  
#Construct validity (hypothesis 3) 

mod4 <-'
indiv=~indiv1+indiv2+indiv3+indiv4
indiv1~~indiv3
context=~context1+context2+context3+context4
crs=~prayer+service+refl1+refl2+exp1+exp2+ideol1+ideol2
refl1~~refl2
exp1~~exp2
ideol1~~ideol2
#RE as subject
re=~subject
'
fitmod4 <- cfa(mod4, data=data, estimator="MLR", missing="fiml")
summary(fitmod4, fit.measures = T, standardize=T)
mi<-modindices(fitmod4, sort=T, standardized=T, minimum.value=3.84)
mi[mi$op == "~~",]
mi[mi$op == "=~",]
standardizedSolution (fitmod4)
reliability (fitmod4)

#-------------------------------------------------------------------------------------------------
#Unique explanatory Value of Religious Education as a Subject	when controlling for Religiosity (hypothesis 4)
#----------------------------------------------------------------------------------------------
  
#Step 1.1

sem1 <-'
context=~context1+context2+context3+context4
context~subject
'
fitsem1 <- sem(sem1, data=data, estimator="MLR", missing="fiml")
summary(fitsem1, fit.measures = T, standardize=T)
mi<-modindices(fitsem1, sort=T, standardized=T, minimum.value=3.84)
mi[mi$op == "~~",]
standardizedSolution (fitsem1)
inspect (fitsem1,"r2")

#Step 1.2

sem2 <-'
context=~context1+context2+context3+context4
crs=~prayer+service+refl1+refl2+exp1+exp2+ideol1+ideol2
refl1~~refl2
exp1~~exp2
ideol1~~ideol2
context~subject+crs
'
fitsem2 <- sem(sem2, data=data, estimator="MLR", missing="fiml")
summary(fitsem2, fit.measures = T, standardize=T)
mi<-modindices(fitsem2, sort=T, standardized=T, minimum.value=3.84)
mi[mi$op == "~~",]
standardizedSolution (fitsem2)
inspect (fitsem2 ,"r2")

#Step 2.1

sem3 <-'
indiv=~indiv1+indiv2+indiv3+indiv4
indiv1~~indiv3
indiv~subject
'
fitsem3 <- sem(sem3, data=data, estimator="MLR", missing="fiml")
summary(fitsem3, fit.measures = T, standardize=T)
mi<-modindices(fitsem3, sort=T, standardized=T, minimum.value=3.84)
mi[mi$op == "~~",]
standardizedSolution (fitsem3)
inspect (fitsem3 ,"r2")

#Step 2.2

sem4 <-'
indiv=~indiv1+indiv2+indiv3+indiv4
indiv1~~indiv3
crs=~prayer+service+refl1+refl2+exp1+exp2+ideol1+ideol2
refl1~~refl2
exp1~~exp2
ideol1~~ideol2
indiv~subject+crs
'
fitsem4 <- sem(sem4, data=data, estimator="MLR", missing="fiml")
summary(fitsem4, fit.measures = T, standardize=T)
mi<-modindices(fitsem4, sort=T, standardized=T, minimum.value=3.84)
mi[mi$op == "~~",]
standardizedSolution (fitsem4)
inspect (fitsem4 ,"r2")