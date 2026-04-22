library(tidyverse)
getwd()

#Function for DF creation -------------------------------------------------


rawtodfs <- function(df, list_sep, name){
  L <- list()
  for(i in 1:length(list_sep)){
    n <- list_sep[[i]]
    L[[i]] <- df[, n, drop = FALSE]
  }
  names(L) <- name
  return(L)
}



#Variables  -----------------------------------------------------------------

#Importing data
data <- read_csv("C:/Users/Admin/Desktop/fp_main.csv")

#Gender as Factor
data$Gender<-factor(data$Gender, 
                    levels = c("Male", "Female"), 
                    labels = c("Male", "Female"))


#Creatng main df
alldata <- rawtodfs(data, list(c(2,3:23), c(2,24:27), c(2,28:37), c(2,38:49)), 
                    name = c("SFPQ", "ABS", "TMGS", "PSS"))


#Flow Proneness
names(alldata$SFPQ) <- c("Gender", "Boredom", "Balance", "Goals", "Feedback", "Concentration", "Control", "Enjoyment", 
                 "Boredom1", "Balance1", "Goals1", "Feedback1", "Concentration1", "Control1", "Enjoyment1", 
                 "Boredom2", "Balance2", "Goals2", "Feedback2", "Concentration2", "Control2", "Enjoyment2")


#Academic Buoyancy
names(alldata$ABS)<-c("Gender", "Setbacks", "Stress","Pressure_Dealing", "Bad_Marks")


#Grit
names(alldata$TMGS) <- c("Gender", "Effort1", "Effort2", "Effort3", "Consistency1", 
                 "Consistency2", "Consistency3", "Adapt1", "Adapt2", "Adapt3", "Adapt4")


#Perceived Social Support
names(alldata$PSS) <- c("Gender", "SO1", "SO2", "FA1", "FA2", "SO3", "FR1", "FR2", 
                "FA3", "FR3", "SO4", "FA4", "FR4")


#Reverse Scoring---------------------------------------------------------------


#Flow Proneness

alldata$SFPQ[, c("Boredom", "Boredom1", "Boredom2")] <- map(
  alldata$SFPQ[, c("Boredom", "Boredom1", "Boredom2")], ~ 6 - .x)

#Grit

alldata$TMGS[, c("Consistency1", "Consistency2", "Consistency3")] <- map(
  alldata$TMGS[, c("Consistency1", "Consistency2", "Consistency3")], ~ 6 - .x)



#Adding Mean Columns-----------------------------------------------------------

alldata$SFPQ$Mean<-rowMeans(alldata$SFPQ[,2:22]) #Flow Proneness

alldata$ABS$Mean<-rowMeans(alldata$ABS[,2:5])  #Academic Buoyancy

alldata$TMGS$Mean<-rowMeans(alldata$TMGS[,2:11]) #Grit

alldata$PSS$Mean<-rowMeans(alldata$PSS[,2:13]) #Perceived Social Support



#Ranks-------------------------------------------------------------------------

#Creating Ranks and Levels for Academic Buoyancy
alldata$ABS <-  alldata$ABS |> 
  mutate(
    ranks = rank(Mean),
    level = if_else(ranks > nrow(alldata$ABS)/2, "High", "Low")
  )


#Transforming Levels into a Factor
alldata$ABS$level <- factor(alldata$ABS$level,
                    levels = c("Low", "High"),
                    labels = c("Low", "High"))


#Adding levels to SFPQ data frame
alldata$SFPQ$level <- alldata$ABS$level



#Subsets-----------------------------------------------------------------------

#Creating Subsets for Low and High ABS levels with SFPQ scores

highBuoy<-subset(alldata$SFPQ, level == "High")

lowBuoy<-subset(alldata$SFPQ, level == "Low")


#Creating Data Frame with only Scale Means

final_data_means<-tibble(
  Gender = alldata$SFPQ$Gender, 
  SFPQ = alldata$SFPQ$Mean, 
  ABS = alldata$ABS$Mean, 
  TMGS = alldata$TMGS$Mean, 
  MSPSS = alldata$PSS$Mean
)
