# TES-FR - Audrin, Hascoët, Burel & Gay, 2024##############

library(jmv)
library(lavaan)
library(readr)
library(dplyr)
library(semTools)
library(lavaan)
library(lavaanPlot)
library(psych)
library(ggplot2)
library(tidyverse)
library(stargazer)
library(readr)
library(dplyr)
library(lavaan)
library(lavaanPlot)
library(knitr)
library(semTools)
library(psych)
library(EGAnet)
library(NetworkToolbox)
library(bootnet)
library(qgraph)
library(CliquePercolation)

######### study 1 #########################

#descriptive analyses #####
 
describe(data_TES_study_1)
names(data_TES_study_1)

# EFA #############
efa_f1 <-
  cfa(model = f1,
      data = demisample1_OSF,
      rotation = "oblimin",
      estimator = "WLSMV",
      ordered = TRUE)


efa_f2 <- 
  cfa(model = f2,
      data = demisample1_OSF,
      rotation = "oblimin",
      estimator = "WLSMV",
      ordered = TRUE)


efa_f3 <- 
  cfa(model = f3,
      data = demisample1_OSF,
      rotation = "oblimin",
      estimator = "WLSMV",
      ordered = TRUE)

summary(efa_f1, fit.measures = TRUE, standardized = T) 
summary(efa_f2, fit.measures = TRUE, standardized = T) 
summary(efa_f3, fit.measures = TRUE, standardized = T) 

########## CFA #################

model <- 'joy =~Emotion_ens_1+Emotion_ens_2+Emotion_ens_3+Emotion_ens_4
           anger =~Emotion_ens_5+Emotion_ens_6+Emotion_ens_7+Emotion_ens_8
           anxiety =~Emotion_ens_9+Emotion_ens_10+Emotion_ens_11+Emotion_ens_12
          Emotion_ens_5~~Emotion_ens_7'

fit <- cfa(model, data=demisample2_OSF, estimator = "MLR")
summary(fit, fit.measures=TRUE, standardized = T) 
######################### #########################
################# invariance ###############
##################################################
##########################gender invariance #######
##################################################
# configural invariance
demisample2_OSF_filtered <- demisample2_OSF %>% 
  filter(Genre %in% c("Femme", "Homme"))

model <- 'joy_ens =~Emotion_ens_1+Emotion_ens_2+Emotion_ens_3+Emotion_ens_4
           colere_ens =~Emotion_ens_5+Emotion_ens_6+Emotion_ens_7+Emotion_ens_8
           anxiete_ens =~Emotion_ens_9+Emotion_ens_10+Emotion_ens_11+Emotion_ens_12
Emotion_ens_7~~Emotion_ens_5
'

#weak invariance
fit3 <- cfa(model, demisample2_OSF_filtered, estimator = "MLR", group = "Genre", group.equal = "loadings")
summary(fit3, fit.measures=TRUE, standardized = T) 
fitMeasures(fit3, c("CFI", "NCI"))
Mc(fit3) 

# strong invariance
fit4 <- cfa(model, demisample2_OSF_filtered, estimator = "MLR", group = "Genre", group.equal = c("intercepts", "loadings"))
summary(fit4, fit.measures=TRUE, standardized = T) 
fitMeasures(fit4, c("NNFI", "CFI"))
Mc(fit4) 

#################################################
#INVARIANCE FOR THE TYPE OF STUDIES ############
################################################
# configural invariance 

model <- 'joy_ens =~Emotion_ens_1+Emotion_ens_2+Emotion_ens_3+Emotion_ens_4
           colere_ens =~Emotion_ens_5+Emotion_ens_6+Emotion_ens_7+Emotion_ens_8
           anxiete_ens =~Emotion_ens_9+Emotion_ens_10+Emotion_ens_11+Emotion_ens_12
          Emotion_ens_7~~Emotion_ens_5
'
fit5 <- cfa(model, demisample2_OSF_filtered, estimator = "MLR", group = "Formation")
summary(fit5, fit.measures=TRUE, standardized = T) 
fitMeasures(fit5, c("NNFI", "CFI", "NCI"))
Mc(fit5)

# weak invariance
fit6 <- cfa(model, demisample2_OSF_filtered, estimator = "MLR", group = "Formation", group.equal = "loadings")
summary(fit6, fit.measures=TRUE, standardized = T) 
fitMeasures(fit6, c("CFI", "NCI"))
Mc(fit6) 

# strong invariance
fit7 <- cfa(model, demisample2_OSF_filtered, estimator = "MLR", group = "Formation", group.equal = c("intercepts", "loadings"))
summary(fit7, fit.measures=TRUE, standardized = T) 
fitMeasures(fit7, c("NNFI", "CFI"))

#################################################
#######network analysis #########################
#################################################
tes_expectancy =data_TES_study_1[c(4:37)]
str(tes_expectancy)
tes_expectancy <- sapply(tes_expectancy,as.numeric)
gr <- list('joy' = c(23:27), 'anger' = c(27:30), 'anxiety'= c(31:34), 'PC'=c(1:12), 'IMP'=c(13, 15, 17, 18, 19, 22), 'INT' = c(14,16,20, 21))
n<-estimateNetwork(tes_expectancy, default= "EBICglasso") # on garde celui là 
plot(n, groups = gr, legend.cex=.35)
centralityPlot(n, include = "all", orderBy = "ExpectedInfluence")

boot1 <- bootnet(n, nCores = 8, nBoots = 1000, type = "nonparametric")
plot(boot1, "edge", plot = "difference",
     onlyNonZero = TRUE, order = "sample")


############ study 2 #######################
### descriptive analyses #####
describe(data_TES_study2)

#######correlation matrix ##############

selected_data_study2_agg <- data_TES_study2[, c(28:33)]
cor_matrix_study2_agg <- cor(selected_data_study2_agg, use = "complete.obs")  # handles missing data by excluding
formatted_cor_matrix_s2_agg <- round(cor_matrix_study2_agg, 3)

#### cfa ##############
model1 <- 'joy_ens =~tes12_j1+ tes12_j2+tes12_j3+tes12_j4
           colere_ens =~tes12_c1+tes12_c2+tes12_c3+tes12_c4
           anxiete_ens =~tes12_a1+tes12_a2+tes12_a3+tes12_a4'
fit <- cfa(model1, data=data_TES_study2, estimator = "MLR")
summary(fit, fit.measures=TRUE, standardized = T)


#### sem #################
model2 <- 'joy =~tes12_j1+ tes12_j2+tes12_j3+tes12_j4
           anger =~tes12_c1+tes12_c2+tes12_c3+tes12_c4
           anxiety =~tes12_a1+tes12_a2+tes12_a3+tes12_a4

              ESE  =~ tses12_2 +tses12_3 + tses12_4 + tses12_11 
              EIS =~tses12_5 + tses12_9 +tses12_10 +tses12_12 
              ECM =~tses12_1 +tses12_6 + tses12_7 + tses12_8 

              # regressions
              joy +anger +anxiety ~ ESE +EIS + ECM
              '

fit_study2<- sem(model2, data=data_TES_study2, estimator= "MLM")
summary(fit_study2, fit.measures=TRUE, standardized = T)
