library(tidyverse)
getwd()

#Creating Variables------------------------------------------------------------

#Gender as a Factor
data <- read_csv("C:/Users/Admin/Desktop/fp_main.csv")
data$Gender<-factor(data$Gender, levels = c("Male", "Female"), labels = c("Male", "Female"))
is.factor(data$Gender)


#Flow Proneness
SFPQ <- data[, c(2,3:23)]
names(SFPQ) <- c("Gender", "Boredom", "Balance", "Goals", "Feedback", "Concentration", "Control", "Enjoyment", 
                 "Boredom1", "Balance1", "Goals1", "Feedback1", "Concentration1", "Control1", "Enjoyment1", 
                 "Boredom2", "Balance2", "Goals2", "Feedback2", "Concentration2", "Control2", "Enjoyment2")


#Academic Buoyancy
ABS <- data[, c(2, 24:27)]
names(ABS)<-c("Gender", "Setbacks", "Stress","Pressure_Dealing", "Bad_Marks")


#Grit
TMGS <- data[, c(2, 28:37)]
names(TMGS) <- c("Gender", "Effort1", "Effort2", "Effort3", "Consistency1", 
                 "Consistency2", "Consistency3", "Adapt1", "Adapt2", "Adapt3", "Adapt4")


#Perceived Social Support
PSS <- data[, c(2, 38:49)]
names(PSS) <- c("Gender", "SO1", "SO2", "FA1", "FA2", "SO3", "FR1", "FR2", 
                "FA3", "FR3", "SO4", "FA4", "FR4")




#Reverse Scoring---------------------------------------------------------------

#Flow Proneness
SFPQ$Boredom<-6-SFPQ$Boredom
SFPQ$Boredom1<-6-SFPQ$Boredom1
SFPQ$Boredom2<-6-SFPQ$Boredom2

#Grit
TMGS$Consistency1<-6-TMGS$Consistency1
TMGS$Consistency2<-6-TMGS$Consistency2
TMGS$Consistency3<-6-TMGS$Consistency3



#Adding Mean Columns-----------------------------------------------------------


SFPQ$Mean<-rowMeans(SFPQ[,2:22]) #Flow Proneness

ABS$Mean<-rowMeans(ABS[,2:5])  #Academic Buoyancy

TMGS$Mean<-rowMeans(TMGS[,2:11]) #Grit

PSS$Mean<-rowMeans(PSS[,2:13]) #Perceived Social Support



#Ranks-------------------------------------------------------------------------

#Creating Ranks and Levels for Academic Buoyancy
ABS <-  ABS |> 
  mutate(
    ranks = rank(Mean),
    level = if_else(ranks > nrow(ABS)/2, "High", "Low")
  )


#Transforming Levels into a Factor
ABS$level <- factor(ABS$level,
                    levels = c("Low", "Mid", "High"),
                    labels = c("Low", "Mid", "High"))


levels(ABS$level)

#Adding levels to SFPQ data frame
SFPQ$level <- ABS$level



#Subsets-----------------------------------------------------------------------

#Creating Subsets for Low and High ABS levels with SFPQ scores

highBuoy<-subset(SFPQ, level == "High")

lowBuoy<-subset(SFPQ, level == "Low")


#Creating Data Frame with only Scale Means

final_data_means<-cbind(SFPQ$Gender, SFPQ$Mean, ABS$Mean, TMGS$Mean, PSS$Mean)

final_data_means<-data.frame(final_data_means)

names(final_data_means)<-c("Gender", "SFPQ", "ABS", "TMGS", "MSPSS")


#Converting Gender into a Factor
final_data_means$Gender <- SFPQ$Gender
