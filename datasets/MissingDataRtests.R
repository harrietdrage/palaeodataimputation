
# Comparison of different R packages imputing data
# ===============================================================================

library(devtools)
install_github("haghish/mlim")
library(mlim)

rm(list = ls())
library(mice)
install.packages("missForest")
install.packages("VIM")
library(missForest)
library(VIM)
install.packages("missRanger")
library(missRanger)

install.packages("h2o", type = "source", repos = (c("http://h2o-release.s3.amazonaws.com/h2o/latest_stable_R")))
library(h2o)

h2o.shutdown()
localH2O = h2o.init(ip = "localhost",
                    port = 54321,
                    startH2O = TRUE,
                    max_mem_size="16G",
                    nthreads = -1)
#the above because the h2o dependency in mlim wasn't working properly, I think it wasn't setting the memory properly
#can try shutting down and restarting the h2o instance if the memory dedicated isn't enough
#restart h2o manually between each test - starting through mlim seems to be constraining the memory use


# Add artificial missing data - random added missing data (certain variables excl.)
# ===============================================================================

######MISSING DATA TEST 1 - PBDB OCCURRENCE DATA
occurrencedata <- read.csv("Missingdatatest1_PBDB_USE.csv")
occurrencedataNA <- occurrencedata

#convert proportion of data to NAs, where p is the proportion. Can do total dataset or each variable individually
occurrencedataNA$max_ma <- mlim.na(occurrencedata$max_ma, p = 0.5, stratify = TRUE, seed = 10)
occurrencedataNA$min_ma <- mlim.na(occurrencedata$min_ma, p = 0.5, stratify = TRUE, seed = 11)
occurrencedataNA$lng <- mlim.na(occurrencedata$lng, p = 0.5, stratify = TRUE, seed = 12)
occurrencedataNA$lat <- mlim.na(occurrencedata$lat, p = 0.5, stratify = TRUE, seed = 13)
occurrencedataNA$order <- mlim.na(occurrencedata$order, p = 0.5, stratify = TRUE, seed = 14)
occurrencedataNA$family <- mlim.na(occurrencedata$family, p = 0.5, stratify = TRUE, seed = 15)
occurrencedataNA$country <- mlim.na(occurrencedata$country, p = 0.5, stratify = TRUE, seed = 16)

occurrencedataMAR$genus <- as.factor(occurrencedataMAR$genus)
occurrencedataMAR$species <- as.factor(occurrencedataMAR$species)
occurrencedataMAR$early_interval <- as.factor(occurrencedataMAR$early_interval)
occurrencedataMAR$order <- as.factor(occurrencedataMAR$order)
occurrencedataMAR$family <- as.factor(occurrencedataMAR$family)
occurrencedataMAR$country <- as.factor(occurrencedataMAR$country)
#convert character variables to factor class


######MISSING DATA TEST 2 - RAW MORPHOMETRIC OUTLINE DATA
outlinedata <- read.csv("Missingdatatest2_outlines.csv")
outlinedataNA <- outlinedata

#convert proportion of data to NAs, where p is the proportion - added NAs only to numeric variables
outlinedataNA <- mlim.na(outlinedata, p = 0.7, stratify = TRUE, classes = "numeric", seed = 1000)

outlinedataMNAR$Genus <- as.factor(outlinedataMNAR$Genus)
outlinedataMNAR$Species <- as.factor(outlinedataMNAR$Species)
outlinedataMNAR$System_Period <- as.factor(outlinedataMNAR$System_Period)
outlinedataMNAR$Order <- as.factor(outlinedataMNAR$Order)
outlinedataMNAR$Family <- as.factor(outlinedataMNAR$Family)


######MISSING DATA TEST 3 - PRINCIPLE COMPONENTS
PCdata <- read.csv("./datasets/Missingdatatest3_PCs.csv")
PCdataNA <- PCdata

#convert proportion of data to NAs, where p is the proportion - added NAs only to numeric variables
PCdataNA <- mlim.na(PCdata, p = 0.7, stratify = TRUE, classes = "numeric", seed = 1000)

PCdataMNAR$Genus <- as.factor(PCdataMNAR$Genus)
PCdataMNAR$Species <- as.factor(PCdataMNAR$Species)
PCdataMNAR$System_Period <- as.factor(PCdataMNAR$System_Period)
PCdataMNAR$Order <- as.factor(PCdataMNAR$Order)
PCdataMNAR$Family <- as.factor(PCdataMNAR$Family)


######MISSING DATA TEST 4 - MOULT SPECIMEN MEASUREMENTS
moultdata <- read.csv("Missingdatatest4_Moults.csv")
moultdataNA <- moultdata

#convert proportion of data to NAs, where p is the proportion. Can do total dataset or each variable individually
moultdataNA$Order <- mlim.na(moultdata$Order, p = 0.3, stratify = TRUE, seed = 10)
moultdataNA$Family <- mlim.na(moultdata$Family, p = 0.3, stratify = TRUE, seed = 11)
moultdataNA$Country <- mlim.na(moultdata$Country, p = 0.3, stratify = TRUE, seed = 12)
moultdataNA$Age <- mlim.na(moultdata$Age, p = 0.3, stratify = TRUE, seed = 13)
moultdataNA$Pygidium <- mlim.na(moultdata$Pygidium, p = 0.3, stratify = TRUE, seed = 14)
moultdataNA$Suture <- mlim.na(moultdata$Suture, p = 0.3, stratify = TRUE, seed = 15)
moultdataNA$Genal_Spines <- mlim.na(moultdata$Genal_Spines, p = 0.3, stratify = TRUE, seed = 16)
moultdataNA$Axial_Spines <- mlim.na(moultdata$Axial_Spines, p = 0.3, stratify = TRUE, seed = 17)
moultdataNA$Pygidial_Spines <- mlim.na(moultdata$Pygidial_Spines, p = 0.3, stratify = TRUE, seed = 18)
moultdataNA$Eyes <- mlim.na(moultdata$Eyes, p = 0.3, stratify = TRUE, seed = 19)
moultdataNA$Segment <- mlim.na(moultdata$Segment, p = 0.3, stratify = TRUE, seed = 20)
moultdataNA$Thorax_Width <- mlim.na(moultdata$Thorax_Width, p = 0.3, stratify = TRUE, seed = 21)
moultdataNA$Thorax_Length <- mlim.na(moultdata$Thorax_Length, p = 0.3, stratify = TRUE, seed = 22)
moultdataNA$Anterior_Thorax_Width <- mlim.na(moultdata$Anterior_Thorax_Width, p = 0.3, stratify = TRUE, seed = 23)
moultdataNA$Pygidium_Width <- mlim.na(moultdata$Pygidium_Width, p = 0.3, stratify = TRUE, seed = 24) #not working for some reason
moultdataNA$Pygidium_Length <- mlim.na(moultdata$Pygidium_Length, p = 0.3, stratify = TRUE, seed = 25)
moultdataNA$Cranidium_Width <- mlim.na(moultdata$Cranidium_Width, p = 0.3, stratify = TRUE, seed = 26)
moultdataNA$Cranidium_Length <- mlim.na(moultdata$Cranidium_Length, p = 0.3, stratify = TRUE, seed = 27)
moultdataNA$TBL <- mlim.na(moultdata$TBL, p = 0.3, stratify = TRUE, seed = 28)

moultdataMNAR$Order <- as.factor(moultdataMNAR$Order)
moultdataMNAR$Family <- as.factor(moultdataMNAR$Family)
moultdataMNAR$Country <- as.factor(moultdataMNAR$Country)
moultdataMNAR$Age <- as.factor(moultdataMNAR$Age)
moultdataMNAR$Pygidium <- as.factor(moultdataMNAR$Pygidium)
moultdataMNAR$Suture <- as.factor(moultdataMNAR$Suture)
moultdataMNAR$Genal_Spines <- as.factor(moultdataMNAR$Genal_Spines)
moultdataMNAR$Axial_Spines <- as.factor(moultdataMNAR$Axial_Spines)
moultdataMNAR$Pygidial_Spines <- as.factor(moultdataMNAR$Pygidial_Spines)
moultdataMNAR$Eyes <- as.factor(moultdataMNAR$Eyes)
moultdataMNAR$Genus <- as.factor(moultdataMNAR$Genus)
moultdataMNAR$Species <- as.factor(moultdataMNAR$Species)
#convert character variables to factor class


######MISSING DATA TEST 5 - PHYLOGENY
phylogeny <- read.csv("Missingdatatest5_phylogeny.csv")




######For utility
#write csv for each dataset with introduced NAs, so the exact same datasets are used throughout subsequent analyses, and the two datasets can be compared in future
#though as long as the seeds are set the same above, the exact same NA datasets should be created
write.csv(occurrencedataNA, "PBDBdataNA_0.05p.csv")

#later load the same datasets with introduced NAs from the above process, ensuring same datasets are used throughout
occurrencedataMNAR <- read.csv("Missingdatatest1_PBDB_MNAR_postimputationMIDASpy_0.1p100epoch_errorXXX.csv")

PCdataMAR <- read.csv("./datasets/Datasets-addedNA/PCdataMAR_0.1p.csv")

PCdataMNAR <- subset(PCdataMNAR, select = -c(X))




# Add artificial missing data - not-at-random missing data MNAR
# Attempted using https://rmisstastic.netlify.app/how-to/generate/misssimul but errors
# Attempted using ampute from mice package but there is an issue with there being a too big pattern (see https://github.com/amices/mice/issues/317) and so it NAs the entire variable column
# ===============================================================================
install.packages("missMethods")
library(missMethods)

set.seed(1000)

# E.g. Generate MNAR values using a censoring mechanism. This leads to a missing value in “X”, if the "x"-value is below the 10 % quantile of “X”:
#moultdataMNAR <- delete_MNAR_censoring(moultdata, 0.1, c("Order", "Family"))
# The censoring method was quite extreme in removal, so the one below uses a 1:X fraction instead for removal: "Numeric with length one (0 < x < Inf); odds are 1 to x for the probability of a value to be missing in group 1 against the probability of a value to be missing in group 2"
occurrencedataMNAR <- delete_MNAR_1_to_x(occurrencedata, 0.7, x = 3, cols_mis = c("max_ma", "min_ma", "lng", "lat", "order", "family", "country"))
# Ok the above works perfectly, and we can just change the 0.X value.
write.csv(occurrencedataMNAR, "PBDBdataMNAR_0.7.csv")

outlinedataMNAR <- delete_MNAR_1_to_x(outlinedata, 0.7, x = 2, cols_mis = c(6:261))
write.csv(outlinedataMNAR, "outlinedataMNAR_0.7.csv")

PCdataMNAR <- delete_MNAR_1_to_x(PCdata, 0.7, x = 2, cols_mis = c("PC1", "PC2"))
write.csv(PCdataMNAR, "PCdataMNAR_0.7.csv")

moultdataMNAR <- delete_MNAR_1_to_x(moultdata, 0.7, x = 1, cols_mis = c("Order", "Family", "Country", "Age", "Pygidium", "Suture", "Genal_Spines", "Axial_Spines", 
                                                                                   "Pygidial_Spines", "Eyes", "Segment", "Thorax_Width", "Thorax_Length", "Anterior_Thorax_Width", 
                                                                                   "Pygidium_Length", "Cranidium_Width", "Cranidium_Length", "TBL")) #pygidium width still doesn't work, just ignore it doesn't matter
write.csv(moultdataMNAR, "moultdataMNAR_0.7.csv")



# Single imputation tests using the different packages/algorithms to compare
# ===============================================================================
# mlim single or multiple imputation giving it X seconds to fine-tune each imputation
MLIM <- mlim(PCdataMNAR, m=1, seed = 1000, tuning_time = 600, algos = "XGB")
#using a tuning time of 900 made no difference to the error
#look at error by comparing to original dataset - can also do this for each variable separately
print(MLIMerror <- mlim.error(MLIM, PCdataMNAR, PCdata))
write.csv(MLIM, "Missingdatatest4_moults_MNAR_postimputationMLIMsingle0.05p_0.558error.csv")


# kNN Imputation with VIM
kNN <- kNN(PCdataMAR, imp_var=FALSE)
print(kNNerror <- mlim.error(kNN, PCdataMAR, PCdata))
write.csv(kNN, "Missingdatatest3_PCs_postimputationkNNsingle0.1p_1.03error.csv")


# Single imputation with MICE
# better to change to fewer imputations <20 (each takes 1.5+ hours for PBDB, longer if more missing data) and try multiple imputations
MC <- mice(occurrencedataMAR, m=1, maxit = 10, remove.collinear = FALSE, seed = 1000, method = 'sample')
MC2 <- complete(MC)
#outlinedataNA <- subset(outlinedataNA, select = -c(X))
#MC2 <- subset(MC2, select = -c(X))
print(MCerror <- mlim.error(MC2, occurrencedataMAR, occurrencedata))
write.csv(MC2, "Missingdatatest1_PBDB_MAR_postimputationMICEsingle0.5p10iter_1.42error_sample_rerun.csv")


# NOT USED IN MOST SUBSEQUENT ANALYSES - REPLACED WITH MISSRANGER
# Random Forest Imputation with missForest, can only be used if <53 categories in each categorical variable
#set.seed(1000)
#RF <- missForest(occurrencedataNA[c(3:8)]) #need to add the column specifiers otherwise it gets confused with including categorical variables
#RFdataset <- data.frame(occurrencedataNA[1:2], RF$ximp)
#RFdataset <- RFdataset[,c(1,2,3,4,5,6,7,8)]
#print(RFerror <- mlim.error(RFdataset, occurrencedataNA, occurrencedata))
#write.csv(RFdataset, "Missingdatatest4_Moults_postimputationmissforest0.2p_0.287error.csv")


# Single imputation using Random Forest, but package missRanger due to limitations of missForest. Predictive mean matching caused categorical variables to fail to be imputed
set.seed(1000)
mR <- missRanger(outlinedataNA, num.trees = 100)
#moultdataNA <- subset(moultdataNA, select = -c(X))
#mR <- subset(mR, select = -c(X))
print(mRerror <- mlim.error(mR, outlinedataNA, outlinedata))
write.csv(mR, "Missingdatatest2_Outlines_postimputationmissranger0.7p_0.0871error.csv")



# multiple imputation with mlim, giving it 180 seconds to fine-tune each imputation - increase the value of m
# ===============================================================================
MLIM2 <- mlim(PCdataNA, m = 5, seed = 1000, tuning_time = 180) 
print(MLIMerror2 <- mlim.error(MLIM2, PCdataNA, PCdata))
mids <- mlim.mids(MLIM2, PCdataNA)
MLIMdataset <- complete(mids)
write.csv(RFdataset, "Missingdatatest2_outlines_postimputationmlim5imput0.1p_0.937error.csv")




# THEN, we also run the imputation analyses on the same datasets with the same random error levels generated
# using MIDAS in python, to compare to the errors and results of the tests here.
# you have to reorder the column output, and liberally use text-to-column to deal with the categorical variable formatting
# ===============================================================================
setwd("/Users/hdrage/Documents/Projects/Missing data/Results-imputed dataMAR")

midasPBDB <- read.csv("Missingdatatest1_PBDB_postimputationMIDASpy_0.05p100epoch_all10imputes_v2.csv")
midasOutline <- read.csv("Missingdatatest2_outlines_postimputationMIDASpy_0.05p100epoch_all10imputes.csv")
midasPC <- read.csv()
midasMoult <- read.csv()













# rMIDAS TESTS!!!
# ===============================================================================

devtools::install_github("MIDASverse/rMIDAS")
library(rMIDAS)

set_python_env(x = "rmidas", type = "conda")

# can add missing data as for the other tests using mlim, but also using rMIDAS by the below:
#set.seed(1000)
#datasetNA <- add_missingness(dataset, prop = 0.1)

# designate categorical and binary variables
occurrence_cat <- c('genus', 'species', 'early_interval', 'order', 'family', 'country')
#adult_bin <- c()

# Apply rMIDAS preprocessing steps
occurrence_conv <- convert(occurrencedataNA, 
                      #bin_cols = adult_bin, 
                      cat_cols = occurrence_cat,
                      minmax_scale = TRUE) #this scales continuous variables between 0 and 1 to improve convergence in model training

# Train the model for 20 epochs
occurrence_train <- train(occurrence_conv,
                     training_epochs = 20,
                     layer_structure = c(128,128),
                     input_drop = 0.75,
                     seed = 1000)

# aaaand it doesn't work from here... it seems to all be in order, but my R crashes every time.




#############
### test error using mlim method by importing imputed dataset following MIDASpy

setwd("/Users/hdrage/Documents/Projects/Missing data/Datasets-addedNA")
occurrencedataNA <- read.csv("PBDBdataMNAR_0.7.csv")
#occurrencedataNA <- subset(occurrencedataNA, select = -c(X))

setwd("/Users/hdrage/Documents/Projects/Missing data/Results-imputeddataMNAR/USE_datasets_MNAR")
post <- read.csv("Missingdatatest1_PBDB_MNAR_postimputationMLIMsingle0.7p_1.53error.csv")

post <- subset(post, select = -c(X.1, X))
occurrencedataNA <- subset(occurrencedataNA, select = -c(X))
occurrencedata <- subset(occurrencedata, select = -c(X))
#post[, 4:5] <- round(post[, 4:5], digits = 1)

print(error <- mlim.error(post, occurrencedataNA, occurrencedata))





# Graphs for comparisons / tests of efficacy on real data
# ===============================================================================

# compare time taken for tests, currently using the 0.1 dasets, update for each dataset

test <- c('MIDASpy', 'mlim', 'kNN', 'MICE', 'randomforest')
timePBDB <- c(27, 42, 4, 694, 0)
timeOutline <- c(2, 60, 3, 0, 10)
timePC <- c(1, 1, 0.1, 40, 0.1)
timeMoult <- c(0.1, 7, 0.1, 7, 1)

#times at 0.1 error ish, MIDAS with 100 epochs, rf doesn't work with that many categories, MICE 3-5 iterations - 0s when the method doesn't work
timedata <- data.frame(test, timePBDB, timeOutline, timePC, timeMoult)

library(ggplot2)
ggplot(timedata, aes(x=reorder(test,-timeMoult), y=timeMoult, fill = as.factor(test))) + geom_bar(stat = "identity") +
  theme_bw() + theme(axis.text = element_text(size = 15), axis.title = element_text(size = 15), legend.position = "none") + 
  scale_fill_brewer(palette = "Set2") + geom_text(aes(label = timeMoult, vjust = 1.5,  size = 9)) + xlab("Test") + ylab("Time taken (min)")

#errors at 0.1p - 0s when the method doesn't work. Update PBDB result for MICE
errorPBDB <- c(4.02, 0.494, 0.280, 2.26, 0)
errorOutline <- c(0.0931, 0.167, 0.129, 0, 0.0354)
errorPC <- c(1.16, 0.696, 0.752, 3.291, 0.766)
errorMoult <- c(0.703, 0.216, 0.485, 2.67, 0.274)

errordata <- data.frame(test, errorPBDB, errorOutline, errorPC, errorMoult)

ggplot(timedata, aes(x=reorder(test,-errorMoult), y=errorMoult, fill = as.factor(test))) + geom_bar(stat = "identity") +
  theme_bw() + theme(axis.text = element_text(size = 15), axis.title = element_text(size = 15), legend.position = "none") + 
  scale_fill_brewer(palette = "Set2") + geom_text(aes(label = errorMoult, vjust = 1.5,  size = 9)) + xlab("Test") + ylab("Error (NRMSE)")






# Tests of efficacy by plotting imputed datasets and comparing against real datasets
# ===============================================================================





###IGNORE
### fixing rows with blanks in original dataset
setwd('/Users/hdrage/Documents/Projects/Missing data/Results-imputeddataMNAR/USE_datasets_MNAR')

mranger <- read.csv("Missingdatatest1_PBDB_MNAR_postimputationmissranger0.7p_1.50error.csv")
mranger <- mranger[ !(mranger$X %in% c(54,997,1549,1670,1684,1764,1881,2776,2887,2909,2912,3206,3219,3228,3272,3351,3717,3768,5084,
                                                5086,5102,5675,5681,6753,6770,9045,9432,10134,10135,10181,10182,10258,10958,13453,13454,
                                                13651,13820,13821,13825,13826,14153,14783,14939,14982,15010,15018,15044,15062,15270,15486,
                                                15865,15866,15867,15868,15877,17422,17750,17757,17893,20037,20038,20042,20043,20815,20917,
                                                20965,20970,21039,21093,21097,21105,21106,21988,21989,22003,22004,22018,22019,22030,22037,
                                                22309,22310,22327)), ]
write.csv(mranger, "Missingdatatest1_PBDB_MNAR_postimputationmissranger0.7p_1.50error.csv")
#need to repeat the above for ALL imputed PBDB datasets, rerun all RMSE error calculations, and delete the rows from the original dataset when finished - DONE, IGNORE CODE FROM NOW ON
###




###dataset1 - PBDB occurrences
install.packages("plyr")
library(plyr)
install.packages("dplyr")
library(dplyr)
library(ggplot2)
#density plots and dwplots for the different numerical variables?

data1original <- read.csv("./datasets/Missingdatatest1_PBDB_USE.csv")

data1midasMAR <- read.csv("./datasets/Results-imputeddataMAR/USE_datasets_MAR/Missingdatatest1_PBDB_postimputationMIDASpy_0.1p100epoch_error1.68.csv")
data1mlimMAR <- read.csv("./datasets/Results-imputeddataMAR/USE_datasets_MAR/Missingdatatest1_PBDB_postimputationMLIMsingle0.1p_1.42error.csv")
data1knnMAR <- read.csv("./datasets/Results-imputeddataMAR/USE_datasets_MAR/Missingdatatest1_PBDB_postimputationkNNsingle0.1p_1.42error_v2.csv")
data1miceMAR <- read.csv("./datasets/Results-imputeddataMAR/USE_datasets_MAR/Missingdatatest1_PBDB_postimputationMICEsingle0.1p10iter_1.52error_pmm_v2.csv")
data1mrangerMAR <- read.csv("./datasets/Results-imputeddataMAR/USE_datasets_MAR/Missingdatatest1_PBDB_postimputationmissranger0.1p_1.42error.csv")

data1midasMNAR <- read.csv("./datasets/Results-imputeddataMNAR/USE_datasets_MNAR/Missingdatatest1_PBDB_MNAR_postimputationMIDASpy_0.1p100epoch_error1.92.csv")
data1mlimMNAR <- read.csv("./datasets/Results-imputeddataMNAR/USE_datasets_MNAR/Missingdatatest1_PBDB_MNAR_postimputationMLIMsingle0.1p_1.38error.csv")
data1knnMNAR <- read.csv("./datasets/Results-imputeddataMNAR/USE_datasets_MNAR/Missingdatatest1_PBDB_MNAR_postimputationkNNsingle0.1p_1.38error.csv")
data1miceMNAR <- read.csv("./datasets/Results-imputeddataMNAR/USE_datasets_MNAR/Missingdatatest1_PBDB_MNAR_postimputationMICEsingle0.1p10iter_1.38error_pmm.csv")
data1mrangerMNAR <- read.csv("./datasets/Results-imputeddataMNAR/USE_datasets_MNAR/Missingdatatest1_PBDB_MNAR_postimputationmissranger0.1p_1.38error.csv")

a1 <- data1original %>% count(order)
a2 <- data1midasMAR %>% count(order)
a3 <- data1mlimMAR %>% count(order)
a4 <- data1knnMAR %>% count(order)
a5 <- data1mrangerMAR %>% count(order)
a3 <- a3[-c(12),]
a5 <- a5[-c(1),]

b2 <- data1midasMNAR %>% count(order)
b3 <- data1mlimMNAR %>% count(order)
b4 <- data1knnMNAR %>% count(order)
b5 <- data1mrangerMNAR %>% count(order)
b4 <- b4[-c(1),]

data1ordersMAR <- data.frame(a1, a2, a3, a4, a5) #mice not included because it failed to impute order
data1ordersMNAR <- data.frame(a1, b2, b3, b4, b5) #mice not included because it failed to impute order
data1ordersMAR <- rename(data1ordersMAR, original = order, MIDASpy = order.1, mlim = order.2, kNN = order.3, missRanger = order.4)
data1ordersMNAR <- rename(data1ordersMNAR, original = order, MIDASpy = order.1, mlim = order.2, kNN = order.3, missRanger = order.4)

write.csv(data1ordersMAR, "./datasets/Results-comparisonplots/Dataset1_PBDB_ordercounts_MAR.csv")
write.csv(data1ordersMNAR, "./datasets/Results-comparisonplots/Dataset1_PBDB_ordercounts_MNAR.csv")
data1ordersplottingMAR <- read.csv("./datasets/Results-comparisonplots/Dataset1_PBDB_ordercounts_MAR.csv")
data1ordersplottingMNAR <- read.csv("./datasets/Results-comparisonplots/Dataset1_PBDB_ordercounts_MNAR.csv")

ggplot(data1ordersplotting, aes(x = order, y = freq, colour = test, shape = test)) + geom_jitter(aes(size = 1, width = 0.25)) +
  theme_bw() + theme(axis.text = element_text(size = 15), axis.title = element_text(size = 15), axis.text.x = element_text(angle = 90, hjust = 1), legend.position = "inside", legend.position.inside = c(0.9,0.8)) + 
  scale_fill_brewer(palette = "Set2") + xlab("Order") + ylab("Occurrence count")

install.packages("palaeoverse")
library(palaeoverse)
library(reshape2)
install.packages("deeptime")
library(deeptime)
library(geomtextpath)
library(ggrepel)

###plotting diversity through time comparison
#
#data1midastime <- group_apply(occdf = data1midas, group = "max_ma", fun = nrow)

#define bins to use - to count occurrences per stage
bins <- time_bins(interval = c("Phanerozoic"), rank = "stage")

#count occurrences by time bin defined above for each dataset
data1originaltime <- bin_time(occdf = data1original, bins = bins, method = "all")
data1midasMNAR <- subset(data1midasMNAR, max_ma <=541)
data1midastime <- bin_time(occdf = data1midasMNAR, bins = bins, method = "all") #put limits on the graph below because midas imputed many occurrences outside of the Ordovician (as much as 900-150Ma!)
data1knntime <- bin_time(occdf = data1knnMNAR, bins = bins, method = "all")
data1micetime <- bin_time(occdf = data1miceMNAR, bins = bins, method = "all")
data1mlimtime <- bin_time(occdf = data1mlimMNAR, bins = bins, method = "all")
data1mrangertime <- bin_time(occdf = data1mrangerMNAR, bins = bins, method = "all")

data1originaltime <- group_apply(occdf = data1originaltime, group = "bin_midpoint", fun = nrow)
data1midastime <- group_apply(occdf = data1midastime, group = "bin_midpoint", fun = nrow)
data1knntime <- group_apply(occdf = data1knntime, group = "bin_midpoint", fun = nrow)
data1micetime <- group_apply(occdf = data1micetime, group = "bin_midpoint", fun = nrow)
data1mlimtime <- group_apply(occdf = data1mlimtime, group = "bin_midpoint", fun = nrow)
data1mrangertime <- group_apply(occdf = data1mrangertime, group = "bin_midpoint", fun = nrow)

#bind datasets to make one graph below
diversitydata <-rbind(data1originaltime, data1knntime, data1micetime, data1mlimtime, data1midastime, data1mrangertime)
diversitydata <- melt(list(original = data1originaltime, kNN = data1knntime, mice = data1micetime, mlim = data1mlimtime, MIDASpy = data1midastime, missRanger = data1mrangertime), id.vars = "bin_midpoint")

#plot all dataset occurrence counts on same graph
diversitydata$bin_midpoint=as.numeric(diversitydata$bin_midpoint) #bin midpoint x axis needs to be numeric for scaling to work in plot
ggplot(diversitydata, aes(x = bin_midpoint, y = value, colour = L1, group = L1)) + geom_point() + geom_line() + 
  scale_fill_brewer(palette = "Set2") + theme_bw() + labs(y = "Occurrence count") + theme(legend.position = "none") +
  scale_x_continuous(name = "Time (Ma)", breaks = seq(440,500,by=5), limits = c(435,500)) +
  geom_textline(aes(label = L1), hjust = 0.9, vjust = -0.1, size = 5)



####also use palaeorotate from palaeoverse to check the coordinates for PBDB occurrences
#rotate occurrences back to Ordovician with paleomap model
data1originalplace <- palaeorotate(occdf = data1original, age = "max_ma", lng = "lng", lat = "lat", method = "point", model = "PALEOMAP")

data1knnMARplace <- palaeorotate(occdf = data1knnMAR, age = "max_ma", lng = "lng", lat = "lat", method = "point", model = "PALEOMAP")

data1midasMARplace <- palaeorotate(occdf = data1midasMAR, age = "max_ma", lng = "lng", lat = "lat", method = "point", model = "PALEOMAP")

data1knnMNARplace <- palaeorotate(occdf = data1knnMNAR, age = "max_ma", lng = "lng", lat = "lat", method = "point", model = "PALEOMAP")

data1midasMNARplace <- palaeorotate(occdf = data1midasMNAR, age = "max_ma", lng = "lng", lat = "lat", method = "point", model = "PALEOMAP")

write.csv(data1originalplace, "./datasets/Results-comparisonplots/Dataset1_original_paleomap.csv")
write.csv(data1knnMARplace, "./datasets/Results-comparisonplots/Dataset1_kNNMAR_paleomap.csv")
write.csv(data1midasMARplace, "./datasets/Results-comparisonplots/Dataset1_midasMAR_paleomap.csv")
write.csv(data1knnMNARplace, "./datasets/Results-comparisonplots/Dataset1_kNNMNAR_paleomap.csv")
write.csv(data1midasMNARplace, "./datasets/Results-comparisonplots/Dataset1_midasMNAR_paleomap.csv")

#only included in supplementary
data1mrangerMARplace <- palaeorotate(occdf = data1mrangerMAR, age = "max_ma", lng = "lng", lat = "lat", method = "point", model = "PALEOMAP")
data1mrangerMNARplace <- palaeorotate(occdf = data1mrangerMNAR, age = "max_ma", lng = "lng", lat = "lat", method = "point", model = "PALEOMAP")
data1mlimMARplace <- palaeorotate(occdf = data1mlimMAR, age = "max_ma", lng = "lng", lat = "lat", method = "point", model = "PALEOMAP")
data1mlimMNARplace <- palaeorotate(occdf = data1mlimMNAR, age = "max_ma", lng = "lng", lat = "lat", method = "point", model = "PALEOMAP")
data1miceMARplace <- palaeorotate(occdf = data1miceMAR, age = "max_ma", lng = "lng", lat = "lat", method = "point", model = "PALEOMAP")
data1miceMNARplace <- palaeorotate(occdf = data1miceMNAR, age = "max_ma", lng = "lng", lat = "lat", method = "point", model = "PALEOMAP")

write.csv(data1mrangerMARplace, "./datasets/Results-comparisonplots/Dataset1_mrangerMAR_paleomap.csv")
write.csv(data1mrangerMNARplace, "./datasets/Results-comparisonplots/Dataset1_mrangerMNAR_paleomap.csv")
write.csv(data1mlimMARplace, "./datasets/Results-comparisonplots/Dataset1_mlimMAR_paleomap.csv")
write.csv(data1mlimMNARplace, "./datasets/Results-comparisonplots/Dataset1_mlimMNAR_paleomap.csv")
write.csv(data1miceMARplace, "./datasets/Results-comparisonplots/Dataset1_miceMAR_paleomap.csv")
write.csv(data1miceMNARplace, "./datasets/Results-comparisonplots/Dataset1_miceMNAR_paleomap.csv")



#example plot
plot(x = data1mrangerMNARplace$max_ma,
     y = data1mrangerMNARplace$p_lat,
     xlab = "Time (Ma)",
     ylab = "Palaeolatitude (\u00B0)",
     xlim = c(490, 443),
     ylim = c(-87, 28),
     xaxt = "n",
     type = "p", pch = 20,
     cex = 0.6,
     main = "missRanger",
     yaxp = c(-80, 20, 5))
axis_geo(side = 1, intervals = "periods")





###################### geometric morphometrics plots to compare methods

data2original <- read.csv("./datasets/Missingdatatest2_outlines.csv")

data2midasMAR <- read.csv("./datasets/Results-imputeddataMAR/USE_datasets_MAR/Missingdatatest2_Outlines_postimputationMIDASpy_0.1p100epoch_error0.307.csv")
data2knnMAR <- read.csv("./datasets/Results-imputeddataMAR/USE_datasets_MAR/Missingdatatest2_outlines_postimputationkNNsingle0.1p_0.129error.csv")
data2miceMAR <- read.csv("./datasets/Results-imputeddataMAR/USE_datasets_MAR/Missingdatatest2_Outlines_postimputationMICEsingle0.1p10iter_0.0495error_pmm.csv")
data2mrangerMAR <- read.csv("./datasets/Results-imputeddataMAR/USE_datasets_MAR/Missingdatatest2_Outlines_postimputationmissranger0.1p_0.0345error.csv")

data2midasMNAR <- read.csv("./datasets/Results-imputeddataMNAR/USE_datasets_MNAR/Missingdatatest2_outlines_MNAR_postimputationMIDASpy_0.1p100epoch_error0.361.csv")
data2knnMNAR <- read.csv("./datasets/Results-imputeddataMNAR/USE_datasets_MNAR/Missingdatatest2_outlines_MNAR_postimputationkNNsingle0.1p_0.173error.csv")
data2miceMNAR <- read.csv("./datasets/Results-imputeddataMNAR/USE_datasets_MNAR/Missingdatatest2_outlines_MNAR_postimputationMICEsingle0.1p10iter_0.0594error_pmm.csv")
data2mrangerMNAR <- read.csv("./datasets/Results-imputeddataMNAR/USE_datasets_MNAR/Missingdatatest2_outlines_MNAR_postimputationmissranger0.1p_0.0412error.csv")

data2knnMAR <- subset(data2knnMAR, select = -c(X))
data2miceMAR <- subset(data2miceMAR, select = -c(X))
data2mrangerMAR <- subset(data2mrangerMAR, select = -c(X))
data2knnMNAR <- subset(data2knnMNAR, select = -c(X))
data2miceMNAR <- subset(data2miceMNAR, select = -c(X))
data2mrangerMNAR <- subset(data2mrangerMNAR, select = -c(X))


#SHAPE ANALYSIS
library(geomorph)
library(Momocs)
library(abind)

#256 coordinates from Harrie tps data
DS2coords<-as.matrix(data2mrangerMNAR[6:261])
#names will be in first column but for now this reads NAs
DS2names<-DS2coords[,1]

#create array with data organised in a way that keeps xy coordinates together
DS2array<-array(DS2coords, dim = c(length(DS2coords[,1]),2,128))

#reorder dimensions in array to be right order for reading by Out function
DS2reordered<-aperm(DS2array, c(3,2,1))

#create fac categories
DS2categories<-c("System_Period","Order","Family","Genus","Species")
#more data in columns in spreadsheeet, so don't do this automatically from id column. Instead do manually from column numbers.
#SETrilobitaStructure<-lf_structure(SEPCnames, names = SEcategories, split = "_", trim.extension = FALSE)

#get data from spreadsheet
DS2Age<-data2mrangerMNAR[,1]
DS2Order<-data2mrangerMNAR[,2]
DS2Family<-data2mrangerMNAR[,3]
DS2Genus<-data2mrangerMNAR[,4]
DS2Species<-data2mrangerMNAR[,5]
#make additional column, Class = Trilobita, for all 400 entries
#HDPCClass<-rep('Trilobita', times = 171)
#make additional column, SuarezEsteve, to show that is where this data comes from
#HDPCSource<-rep('Harrie', times = 171)

#put together fac
DS2TrilobitaStructureManual<-cbind(DS2Age,DS2Order,DS2Family,DS2Genus,DS2Species, colnames(DS2categories))
#need to convert this to 400 strings with different fac separated with _
#paste function is the way.
DS2TrilobitaStructureManualPasted<-paste(DS2TrilobitaStructureManual[,1], DS2TrilobitaStructureManual[,2], DS2TrilobitaStructureManual[,3],DS2TrilobitaStructureManual[,4],DS2TrilobitaStructureManual[,5],sep="_")

categories<-c("System_Period","Order","Family","Genus","Species")

DS2TrilobitaStructure<-lf_structure(DS2TrilobitaStructureManualPasted, names = categories, split = "_", trim.extension = FALSE)

#try to make it into an Out (Momocs structure)
DS2Out <- Out(DS2reordered, fac = DS2TrilobitaStructure)

#Procrustes to align and resize the data
DS2crust_finaldata <- fgProcrustes(DS2Out, coo = T)
stack(DS2crust_finaldata) #check good


#DONE DATA
#save all the plots so we don't have to rerun data
pdf(file = "./datasets/Results-comparisonplots/DS2mrangerMNAR_outlineplot.pdf", height = 6, width = 6)
outlineplot <- panel(DS2crust_finaldata)#, names = DS2crust_finaldata$Family)
dev.off()








######### Dataset 3 - the PC1/2 coordinates derived from the original outline dataset above

data3original <- read.csv("./datasets/Missingdatatest3_PCs.csv")

data3midasMAR <- read.csv("./datasets/Results-imputeddataMAR/USE_datasets_MAR/Missingdatatest3_PCs_postimputationMIDASpy_0.1p100epoch_error0.997.csv")
data3mlimMAR <- read.csv("./datasets/Results-imputeddataMAR/USE_datasets_MAR/Missingdatatest3_PCs_postimputationMLIMsingle0.1p_0.696error.csv")
data3knnMAR <- read.csv("./datasets/Results-imputeddataMAR/USE_datasets_MAR/Missingdatatest3_PCs_postimputationkNNsingle0.1p_1.03error.csv")
data3miceMAR <- read.csv("./datasets/Results-imputeddataMAR/USE_datasets_MAR/Missingdatatest3_PCs_postimputationMICEsingle0.1p10iter_3.291error.csv")
data3mrangerMAR <- read.csv("./datasets/Results-imputeddataMAR/USE_datasets_MAR/Missingdatatest3_PCs_postimputationmissranger0.1p_0.684error.csv")

data3midasMNAR <- read.csv("./datasets/Results-imputeddataMNAR/USE_datasets_MNAR/Missingdatatest3_PCs_MNAR_postimputationMIDASpy_0.1p100epoch_error1.32.csv")
data3mlimMNAR <- read.csv("./datasets/Results-imputeddataMNAR/USE_datasets_MNAR/Missingdatatest3_PCs_MNAR_postimputationMLIMsingle0.1p_0.726error.csv")
data3knnMNAR <- read.csv("./datasets/Results-imputeddataMNAR/USE_datasets_MNAR/Missingdatatest3_PCs_MNAR_postimputationkNNsingle0.1p_0.963error.csv")
data3miceMNAR <- read.csv("./datasets/Results-imputeddataMNAR/USE_datasets_MNAR/Missingdatatest3_PCs_MNAR_postimputationMICEsingle0.1p10iter_1.324error_pmm.csv")
data3mrangerMNAR <- read.csv("./datasets/Results-imputeddataMNAR/USE_datasets_MNAR/Missingdatatest3_PCs_MNAR_postimputationmissranger0.1p_0.694error.csv")

data3knnMAR <- subset(data3knnMAR, select = -c(X))
data3mrangerMAR <- subset(data3mrangerMAR, select = -c(X))
data3mlimMAR <- subset(data3mlimMAR, select = -c(X))
data3miceMAR <- subset(data3miceMAR, select = -c(X))
data3knnMNAR <- subset(data3knnMNAR, select = -c(X))
data3mrangerMNAR <- subset(data3mrangerMNAR, select = -c(X))
data3mlimMNAR <- subset(data3mlimMNAR, select = -c(X))
data3miceMNAR <- subset(data3miceMNAR, select = -c(X))


library(viridis)
library(ggplot2)
library(gghighlight)
library(tidyverse)


pdf(file = "./datasets/Results-comparisonplots/DS3midasMAR_PC.pdf", height = 10, width = 10)
orderhulldata <- ggplot(data3midasMAR, aes(x = PC1, y = PC2)) +
  geom_point(aes(colour = Order), show.legend = FALSE) +
  scale_fill_viridis(discrete = TRUE, name = "Order") +
  scale_color_viridis(discrete = TRUE) + theme_bw() + 
  theme(axis.text = element_text(size = 14), axis.title = element_text(size = 14), plot.title = element_text(size = 16), axis.text.x = element_text(angle = 90, hjust = 1), 
    legend.text = element_text(size = 14), legend.title = element_text(size = 16)) + ggtitle("original")
orderhulldata2 <- data3midasMAR %>% #this just to make convex hulls to add to the plot above
  group_by(Order) %>% 
  slice(chull(PC1, PC2))
orderhulldata + aes(fill = factor(Order)) + geom_polygon(data = orderhulldata2, alpha = 0.5) +
  theme(panel.grid.minor = element_blank()) 
dev.off()


###below a different method to get chulls in ggplot compared to the above is from https://cran.r-project.org/web/packages/ggplot2/vignettes/extending-ggplot2.html
StatChull <- ggproto("StatChull", Stat,
                     compute_group = function(data, scales) {
                       data[chull(data$x, data$y), , drop = FALSE]
                     },
                     
                     required_aes = c("x", "y")
)

stat_chull <- function(mapping = NULL, data = NULL, geom = "polygon",
                       position = "identity", na.rm = FALSE, show.legend = NA, 
                       inherit.aes = TRUE, ...) {
  layer(
    stat = StatChull, data = data, mapping = mapping, geom = geom, 
    position = position, show.legend = show.legend, inherit.aes = inherit.aes,
    params = list(na.rm = na.rm, ...)
  )
}

pdf(file = "./datasets/Results-comparisonplots/DS3original_PC.pdf", height = 5, width = 8)
ggplot(data3original, aes(PC1, PC2, colour = Order)) + 
  geom_point() +
  scale_fill_viridis(discrete = TRUE) +
  scale_color_viridis(discrete = TRUE) + theme_bw() +
  stat_chull(fill = NA) + ggtitle("original")
dev.off()

ggplot(data3mrangerMNAR, aes(PC1, PC2, colour = Order)) + 
  geom_point() +
  scale_fill_manual(values = wes_palette("Darjeeling2", n = 12, type = "continuous")) +
  scale_color_manual(values = wes_palette("Darjeeling2", n = 12, type = "continuous")) + theme_bw() +
  stat_chull(fill = NA) + ggtitle("missRanger")







################Dataset 4 - moulting and traditional morphometrics

data4original <- read.csv("./datasets/Missingdatatest4_Moults.csv")

data4midasMAR <- read.csv("./datasets/Results-imputeddataMAR/USE_datasets_MAR/Missingdatatest4_Moults_MAR_postimputationMIDASpy_0.1p100epoch_error0.952.csv")
data4mlimMAR <- read.csv("./datasets/Results-imputeddataMAR/USE_datasets_MAR/Missingdatatest4_Moults_postimputationMLIMsingle0.1p_0.216error.csv")
data4knnMAR <- read.csv("./datasets/Results-imputeddataMAR/USE_datasets_MAR/Missingdatatest4_Moults_postimputationkNNsingle0.1p_0.485error.csv")
data4miceMAR <- read.csv("./datasets/Results-imputeddataMAR/USE_datasets_MAR/Missingdatatest4_Moults_postimputationMICEsingle0.1p10iter_2.67error_pmm.csv")
data4mrangerMAR <- read.csv("./datasets/Results-imputeddataMAR/USE_datasets_MAR/Missingdatatest4_Moults_postimputationmissranger0.1p_0.276error.csv")

data4midasMNAR <- read.csv("./datasets/Results-imputeddataMNAR/USE_datasets_MNAR/Missingdatatest4_Moults_MNAR_postimputationMIDASpy_0.1p100epoch_error1.00.csv")
data4mlimMNAR <- read.csv("./datasets/Results-imputeddataMNAR/USE_datasets_MNAR/Missingdatatest4_Moults_MNAR_postimputationMLIMsingle0.1p_0.309error.csv")
data4knnMNAR <- read.csv("./datasets/Results-imputeddataMNAR/USE_datasets_MNAR/Missingdatatest4_Moults_MNAR_postimputationkNNsingle0.1p_0.839error.csv")
data4miceMNAR <- read.csv("./datasets/Results-imputeddataMNAR/USE_datasets_MNAR/Missingdatatest4_Moults_MNAR_postimputationMICEsingle0.1p10iter_1.43error_pmm.csv")
data4mrangerMNAR <- read.csv("./datasets/Results-imputeddataMNAR/USE_datasets_MNAR/Missingdatatest4_Moults_MNAR_postimputationmissranger0.1p_0.297error.csv")

a1 <- data4original %>% count(Segment)
data4midasMAR[, 5] <- round(data4midasMAR[, 5], digits = 0)
a2 <- data4midasMAR %>% count(Segment)
a3 <- data4mlimMAR %>% count(Segment)
a4 <- data4knnMAR %>% count(Segment)
a5 <- data4miceMAR %>% count(Segment)
data4mrangerMAR[, 6] <- round(data4mrangerMAR[, 6], digits = 0)
a6 <- data4mrangerMAR %>% count(Segment)

data4midasMNAR[, 5] <- round(data4midasMNAR[, 5], digits = 0)
b2 <- data4midasMNAR %>% count(Segment)
b3 <- data4mlimMNAR %>% count(Segment)
b4 <- data4knnMNAR %>% count(Segment)
b5 <- data4miceMNAR %>% count(Segment)
data4mrangerMNAR[, 6] <- round(data4mrangerMNAR[, 6], digits = 0)
b6 <- data4mrangerMNAR %>% count(Segment)

data4segmentsMAR <- data.frame(a1, a2, a3, a4, a5, a6)
write.csv(data4segmentsMAR, "./datasets/Results-comparisonplots/Dataset4_Moults_MAR_segmentcounts.csv")

data4segmentsMNAR <-rbind(a1, b2, b3, b4, b5, b6)
data4segmentsMNAR <- melt(list(original = a1, kNN = b4, mice = b5, mlim = b3, MIDASpy = b2, missRanger = b6), id.vars = "Segment")
write.csv(data4segmentsMNAR, "./datasets/Results-comparisonplots/Dataset4_Moults_MNAR_segmentcounts.csv")



data4segmentplottingMAR <- read.csv("./datasets/Results-comparisonplots/Dataset4_Moults_MAR_segmentcounts.csv")
data4segmentplottingMNAR <- read.csv("./datasets/Results-comparisonplots/Dataset4_Moults_MNAR_segmentcounts.csv")


ggplot(data4segmentplotting, aes(x = segment, y = freq, fill = test)) + geom_col(position = "dodge") +
  theme_bw() + theme(axis.text = element_text(size = 15), axis.title = element_text(size = 15), axis.text.x = element_text(angle = 90, hjust = 1), legend.position = "inside", legend.position.inside = c(0.90,0.85)) + 
  scale_fill_brewer(palette = "Set2") + xlab("Segment count") + ylab("Occurrence count") + scale_x_continuous(breaks = seq(6,20,by=1))

ggplot(data4segmentplotting, aes(x = segment, y = freq, colour = test, shape = test)) + geom_point(size = 3) +
  theme_bw() + theme(axis.text = element_text(size = 15), axis.title = element_text(size = 15), axis.text.x = element_text(angle = 90, hjust = 1), legend.position = "inside", legend.position.inside = c(0.9,0.88)) + 
  scale_fill_brewer(palette = "Set2") + xlab("Order") + ylab("Occurrence count") + scale_x_continuous(breaks = seq(6,20,by=1))

library(plyr)


a1 <- count(data4original, "Suture")
a2 <- count(data4midas, "Suture")
a3 <- count(data4mlim, "Suture")
a4 <- count(data4knn, "Suture")
a5 <- count(data4mice, "Suture")
a6 <- count(data4forest, "Suture")
data4sutures <- data.frame(a1, a2, a3, a4, a5, a6)
write.csv(data4sutures, "Dataset4_Moults_suturecounts.csv")
data4suturesplotting <- read.csv("Dataset4_Moults_suturecounts.csv")
ggplot(data4suturesplotting, aes(x = suture, y = freq, fill = test)) + geom_col(position = "dodge") +
  theme_bw() + theme(axis.text = element_text(size = 15), axis.title = element_text(size = 15), axis.text.x = element_text(angle = 90, hjust = 1), legend.position = "inside", legend.position.inside = c(0.9,0.7)) + 
  scale_fill_brewer(palette = "Set2") + xlab("Suture type") + ylab("Occurrence count")



#add new column to a1 saying 'original', then do for all tests, and combine datasets together
a1 <- subset(data4original, select = c(Thorax_Width, TBL))
a1$test <- "original"
a2 <- subset(data4midasMAR, select = c(Thorax_Width, TBL))
a2$test <- "MIDASpy"
a3 <- subset(data4mlimMAR, select = c(Thorax_Width, TBL))
a3$test <- "mlim"
a4 <- subset(data4knnMAR, select = c(Thorax_Width, TBL))
a4$test <- "kNN"
a5 <- subset(data4miceMAR, select = c(Thorax_Width, TBL))
a5$test <- "mice"
a6 <- subset(data4mrangerMAR, select = c(Thorax_Width, TBL))
a6$test <- "missRanger"

bodysizeMAR <- rbind(a1,a2,a3,a4,a5,a6)
write.csv(bodysizeMAR, "./datasets/Results-comparisonplots/bodysizeMARplots.csv")

b2 <- subset(data4midasMNAR, select = c(Thorax_Width, TBL))
b2$test <- "MIDASpy"
b3 <- subset(data4mlimMNAR, select = c(Thorax_Width, TBL))
b3$test <- "mlim"
b4 <- subset(data4knnMNAR, select = c(Thorax_Width, TBL))
b4$test <- "kNN"
b5 <- subset(data4miceMNAR, select = c(Thorax_Width, TBL))
b5$test <- "mice"
b6 <- subset(data4mrangerMNAR, select = c(Thorax_Width, TBL))
b6$test <- "missRanger"

bodysizeMNAR <- rbind(a1,b2,b3,b4,b5,b6)
write.csv(bodysizeMNAR, "./datasets/Results-comparisonplots/bodysizeMNARplots.csv")

ggplot(bodysizeMAR, aes(x = Thorax_Width, y = TBL, colour = test, group = test)) + geom_point() + scale_colour_brewer(palette = "Set2") + theme_bw() + 
  labs(x = "Thoracic width (mm)", y = "Total body length (mm)") + facet_grid(vars(test)) + theme(legend.position = "none")

pdf(file = "./datasets/Results-comparisonplots/bodysizeMNARplot.pdf", height = 10, width = 8)
ggplot(bodysizeMNAR, aes(x = Thorax_Width, y = TBL, colour = test, group = test)) + geom_point() + scale_colour_brewer(palette = "Set2") + theme_bw() + 
  labs(x = "Thoracic width (mm)", y = "Total body length (mm)") + facet_grid(vars(test)) + theme(legend.position = "none")
dev.off()






