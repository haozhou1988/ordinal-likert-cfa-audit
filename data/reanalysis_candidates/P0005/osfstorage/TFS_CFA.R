####Analise Factorial Confirmatoria###
###Abrir pacotes###
library(lavaan)
library(semPlot)
library(semTools)

#Modelo 1ª ordem - 5 fatores AFE#
Modelo.5fatores <- 
  'elogio =~ TFS_3 + TFS_5 + TFS_7 + TFS_9
negativo_geral =~ TFS_6 + TFS_8 + TFS_10 + TFS_28
leitura =~ TFS_11 + TFS_14 + TFS_15 + TFS_17 + TFS_18 + TFS_21
matematica =~TFS_23 + TFS_24 + TFS_26 + TFS_27 + TFS_29 + TFS_30 + TFS_32 + TFS_33
negativo_especifico=~ TFS_13 + TFS_19 + TFS_25 + TFS_31'

fitA <- cfa(Modelo.5fatores, estimator = "MLR", data=BD_Feedback_AFC)
summary(fitA, fit.measures=TRUE, standardized = TRUE)


#Modelo 1ª ordem - 8 fatores Burnett#
Modelo.8fatores <- 
  'elogio =~ TFS_1 + TFS_3 + TFS_5 + TFS_7 + TFS_9
negativo_geral =~ TFS_4 + TFS_6 + TFS_8 + TFS_10
esforco_leitura =~ TFS_12 + TFS_15 + TFS_18 + TFS_21
capacidade_leitura =~ TFS_11 + TFS_14 + TFS_17 + TFS_20
negativo_leitura =~ TFS_13 + TFS_16 + TFS_19 + TFS_22
esforco_mat =~ TFS_24 + TFS_27 + TFS_30 + TFS_33
capacidade_mat =~ TFS_23 + TFS_26 + TFS_29 + TFS_32
negativo_mat =~ TFS_25 + TFS_28 + TFS_31 + TFS_34'

fitB <- cfa(Modelo.8fatores, estimator = "MLR", data=BD_Feedback_AFC)
summary(fitB, fit.measures=TRUE, standardized = TRUE)

anova(fitA,fitB)

