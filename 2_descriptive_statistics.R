library(tidyverse)
install.packages("apaTables")
library(apaTables)


#Descriptive Numerical Indicators-------------------------------------------------------------------------


#Means and Standard Deviations
descr_stats <- post_hoc_df |> 
  pivot_longer(
    cols = c(FP_work, FP_maintenance, FP_leisure),
    names_to = "variable",
    values_to = "value"
  ) |> 
  group_by(variable) |> 
  summarise(
    mean = round(mean(value), 2),
    sd = round(sd(value), 2)
  )

#deriving confidence intervals for variables
final_data_means[,c(2:5)] %>%
  summarise(across(everything(), 
                   list(
                     lower_ci = ~t.test(.)$conf.int[1],
                     upper_ci = ~t.test(.)$conf.int[2]
                   )
  ))

#Tables-------------------------------------------------------------------------

#Descriptive Statistical Table

#obtaining dimension sds for high and low academic buoyancy dimensions
#refer post-hoc section in inferential statistics before running this
high_posthoc |> 
  summarise(
    sd = across(c(boredom, balance, goals, feedback, concentration, control, enjoyment),
                ~ sd(.)
    )
  )

low_posthoc |> 
  summarise(
    sd = across(c(boredom, balance, goals, feedback, concentration, control, enjoyment),
                ~ sd(.)
    )
  )

final_table <- tibble(
  Variable = c("Gender", "Male", "Female", "Flow Proneness", 
               "Academic Buoyancy", "Grit", "Perceived Social Support"),
  n = c("", "51", "86", "137", "137", "137", "137"),
  `M(SD)` = c("", "", "", "3.47 (0.46)", "4.34 (1.35)", "3.49 (0.59)", "5.29 (1.08)"),
  `95% C.I.` = c("", "", "", "[3.39, 3.55]", "[4.11, 4.57]", "[3.39, 3.59]", "[5.1, 5.47]")
)

table_output <- nice_table(
  final_table,
  title = c("Descriptive Statistics"),
  note = c("Note. CI = confidence interval.")
)
table_output

table_output <- table_output %>%
  italic(i = 2:3, j = 1) %>%            
  padding(i = 2:3, j = 1, padding.left = 15) %>%
  width(j = 1, width = 2)

table_output




#correlation table
post_hoc_df$FP_Total <- final_data_means$SFPQ
corrmatrix <- corrtable::correlation_matrix(post_hoc_df[,c(1,2,3,8,4,5,6)])
corrmatrix
