library(ggplot2); library(stats); library(Hmisc); library(correlation)
library(pastecs); library(WRS)
library(boot); library(QuantPsyc); library(car); library(rempsyc)
install.packages("rempsyc")
install.packages("stargazer")
install.packages("flextable")

#T-Test-----------------------------------------------------------------------


t.test(highBuoy$Mean, lowBuoy$Mean)

t_test <- nice_t_test(SFPQ, 
            response = "Mean",
            group = "level")

renamed_T <- t_test |> 
  mutate(
    `Dependent Variable` = case_when(
      `Dependent Variable` == "Mean" ~ "Flow Proneness" 
    )
  )

nice_table(renamed_T)


#Effect Size
r <- round(
  sqrt((3.48*3.48)/((3.48*3.48)+121.88)),
  digits = 3
)

#Testing Regression Assumptions------------------------------------------------


#creating dataframe of values
assumptions <- tibble(
  residuals = resid(Model_full),
  fitted = Model_full$fitted.values,
  standardised.residuals = rstandard(Model_full),
  studentized.residuals = rstudent(Model_full),
  cooks.distance = cooks.distance(Model_full),
  dfbeta = dfbeta(Model_full),
  dffit = dffits(Model_full),
  leverage = hatvalues(Model_full),
  covariance.ratios = covratio(Model_full)
 )

assumptions <- round(assumptions, 3) #rounding off dataframe


# checking outliers
#only 1% of cases should be outside +/- 2.5 in standardised.residuals
assumptions$large.residual <- assumptions$standardised.residuals > 2 | assumptions$standardised.residuals < -2
sum(assumptions$large.residual)


#checking influential cases
# cooks distance should be below 1
# average leverage function below, look for values twice or thrice as large

average_leverage <- function(model){
  k <- model$rank - 1;
  n <- model$df.residual + k + 1;
  avg <- (k + 1)/n
  print(round(avg, 4))
}

average_leverage(Model_full)

# CVR boundary = 1 +/- [3(k+1)/n], check for numbers outside this boundary

cvr_boundary <- function(model){
  k <-  model$rank - 1;
  n <-  model$df.residual + k + 1;
  cvr_1 <- round(1 + ((3*(k+1))/n), 4);
  cvr_2 <- round(1 - ((3*(k+1))/n), 4);
  print(paste("Boundaries of CVR are", cvr_1, "to", cvr_2))
}

cvr_boundary(Model_full)

#obtaining numbers from data frame

assumptions[assumptions$large.residual,c(2:5,6)]
assumptions[assumptions$large.residual,c("cooks.distance", "leverage", "covariance.ratios")]

# checking independence of errors
dwt(post_hoc_model)


# checking assumption of non-multi collinearity

vif(Model_full) #vif
#greatest vif > 10, there is cause for concern

mean(vif(Model_full)) #average vif
#if average vif is substantially greater than 1, then model may be biased

1/vif(Model_full) # tolerance
#tolerance < 0.1 is serious problem
#tolerance < 0.2 is potential problem



#Regression Models-------------------------------------------------------------

#Step 1: Control Variables Model
Model_base<-lm(ABS ~ TMGS + MSPSS, final_data_means)
summary.lm(Model_base)


#Step 2: All Variables Included
Model_full<-lm(ABS ~ TMGS + MSPSS + SFPQ, final_data_means)
summary.lm(Model_full)


#Only Grit is significant.
#Perceived Social Support and Flow Proneness are not significant




#Post Hoc T-Tests ----------------------------------------------------------------------

#Creating Dimension Means for High Academic Buoyancy
high_posthoc <- tibble(
  boredom = rowMeans(highBuoy[, c(2,9,16)]),
  balance = rowMeans(highBuoy[,c(3,10,17)]),
  goals = rowMeans(highBuoy[,c(4,11,18)]),
  feedback = rowMeans(highBuoy[,c(5,12,19)]),
  concentration = rowMeans(highBuoy[,c(6,13,20)]),
  control = rowMeans(highBuoy[,c(7,14,21)]),
  enjoyment = rowMeans(highBuoy[,c(8,15,22)])
)



#Low Academic Buoyancy group Dimension Scores
low_posthoc <- tibble(
  boredom = rowMeans(lowBuoy[, c(2,9,16)]),
  balance = rowMeans(lowBuoy[,c(3,10,17)]),
  goals = rowMeans(lowBuoy[,c(4,11,18)]),
  feedback = rowMeans(lowBuoy[,c(5,12,19)]),
  concentration = rowMeans(lowBuoy[,c(6,13,20)]),
  control = rowMeans(lowBuoy[,c(7,14,21)]),
  enjoyment = rowMeans(lowBuoy[,c(8,15,22)])
)

#creating posthoc test
posthoc_t <- tibble(
  boredom = rowMeans(SFPQ[, c(2,9,16)]),
  balance = rowMeans(SFPQ[,c(3,10,17)]),
  goals = rowMeans(SFPQ[,c(4,11,18)]),
  feedback = rowMeans(SFPQ[,c(5,12,19)]),
  concentration = rowMeans(SFPQ[,c(6,13,20)]),
  control = rowMeans(SFPQ[,c(7,14,21)]),
  enjoyment = rowMeans(SFPQ[,c(8,15,22)]),
  level = SFPQ$level
)

#T-Tests
t.test(high_posthoc$boredom, low_posthoc$boredom)
t.test(high_posthoc$balance, low_posthoc$balance)
t.test(high_posthoc$goals, low_posthoc$goals)
t.test(high_posthoc$feedback, low_posthoc$feedback)
t.test(high_posthoc$concentration, low_posthoc$concentration)
t.test(high_posthoc$control, low_posthoc$control)
t.test(high_posthoc$enjoyment, low_posthoc$enjoyment)


#Clarity of Goals, Immediate Feedback, Concentration and Enjoyment are significant




# Post-Hoc Regression----------------------------------------------------------

#creating a dataframe with SFPQ subscale scores
post_hoc_df <- tibble(
  ABS = final_data_means$ABS,
  TMGS = final_data_means$TMGS,
  MSPSS = final_data_means$MSPSS,
  FP_work = rowMeans(SFPQ[,c(2:8)]),
  FP_maintenance = rowMeans(SFPQ[,c(9:15)]),
  FP_leisure = rowMeans(SFPQ[,c(16:22)])
)

post_hoc_model <- lm(ABS ~ TMGS + MSPSS + FP_work + FP_maintenance + FP_leisure, 
                     post_hoc_df)
summary.lm(post_hoc_model)


#Grit and Flow Proneness in Work significantly predict Academic Buoyancy
#Flow Proneness is more significant than Grit
#Social Support, Flow Proneness in Maintenance and in Leisure were insignificant


#Post - Hoc Tables------------------------------------------------------------


#Post - Hocs T-Test Table
post_T <- nice_t_test(posthoc_t,
                      response = names(posthoc_t)[1:7],
                      group = "level")
renamed_post <- post_T |> 
  mutate(
    `Dependent Variable` = case_when(
      `Dependent Variable` == "boredom" ~ "Boredom",
      `Dependent Variable` == "balance" ~ "Balance",
      `Dependent Variable` == "goals" ~ "Explicit Goals",
      `Dependent Variable` == "feedback" ~ "Feedback",
      `Dependent Variable` == "concentration" ~ "Concentration",
      `Dependent Variable` == "control" ~ "Sense of Control",
      `Dependent Variable` == "enjoyment" ~ "Enjoyment"
    )
  )
nice_table(renamed_post)



#Regression Post Hoc Table

post_m1 <- nice_lm(post_hoc_model)
nice_table(post_m1,
           note = "'*' 0.05, '**' 0.01, '***' 0.001")

post_m2 <- post_m1 |> 
  mutate(
    Predictor = case_when(
      Predictor == "TMGS" ~ "Grit",
      Predictor == "MSPSS" ~ "Perceived Social Support",
      Predictor == "FP_work" ~ "FP Work",
      Predictor == "FP_maintenance" ~ "FP Maintenance",
      Predictor == "FP_leisure" ~ "FP Leisure"
    )
  )
nice_table(post_m2,
           note = "'*' 0.05, '**' 0.01, '***' 0.001")


combined <- bind_rows(renamed_T, renamed_post)
nice_table(combined,
           title = "T-Tests for Flow Proneness and Dimensions",
           note = "'*' 0.05, '**' 0.01, '***' 0.001")