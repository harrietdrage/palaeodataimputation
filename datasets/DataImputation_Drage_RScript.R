
# Comparison of different R packages imputing data
# ===============================================================================
# Packages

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

install.packages("plyr")
library(plyr)
install.packages("dplyr")
library(dplyr)
library(ggplot2)
install.packages("palaeoverse")
library(palaeoverse)
library(reshape2)
install.packages("deeptime")
library(deeptime)
library(geomtextpath)
library(ggrepel)
library(gridExtra)

library(geomorph)
install.packages("momocs") #will be replaced by momocs2
library(Momocs)
library(abind)

library(viridis)
library(gghighlight)
library(tidyverse)


# Add artificial missing data - missing at random (MAR)
# ===============================================================================

######MISSING DATASET 1 - PBDB OCCURRENCE DATA
occurrencedata <- read.csv("Missingdatatest1_PBDB_USE.csv")
occurrencedataNA <- occurrencedata

#convert proportion of data to NAs, where p is the proportion. Can do total dataset or each variable individually. 
#Different seeds needed so that the entries for which missing data are generated are not always the same.
occurrencedataNA$max_ma <- mlim.na(occurrencedata$max_ma, p = 0.5, stratify = TRUE, seed = 10)
occurrencedataNA$min_ma <- mlim.na(occurrencedata$min_ma, p = 0.5, stratify = TRUE, seed = 11)
occurrencedataNA$lng <- mlim.na(occurrencedata$lng, p = 0.5, stratify = TRUE, seed = 12)
occurrencedataNA$lat <- mlim.na(occurrencedata$lat, p = 0.5, stratify = TRUE, seed = 13)
occurrencedataNA$order <- mlim.na(occurrencedata$order, p = 0.5, stratify = TRUE, seed = 14)
occurrencedataNA$family <- mlim.na(occurrencedata$family, p = 0.5, stratify = TRUE, seed = 15)
occurrencedataNA$country <- mlim.na(occurrencedata$country, p = 0.5, stratify = TRUE, seed = 16)

#convert character variables to factor class - needed to continue
occurrencedataMAR$genus <- as.factor(occurrencedataMAR$genus)
occurrencedataMAR$species <- as.factor(occurrencedataMAR$species)
occurrencedataMAR$early_interval <- as.factor(occurrencedataMAR$early_interval)
occurrencedataMAR$order <- as.factor(occurrencedataMAR$order)
occurrencedataMAR$family <- as.factor(occurrencedataMAR$family)
occurrencedataMAR$country <- as.factor(occurrencedataMAR$country)


######MISSING DATASET 2 - RAW MORPHOMETRIC OUTLINE DATA
outlinedata <- read.csv("Missingdatatest2_outlines.csv")
outlinedataNA <- outlinedata

#convert proportion of data to NAs, where p is the proportion - added NAs only to numeric variables
outlinedataNA <- mlim.na(outlinedata, p = 0.5, stratify = TRUE, classes = "numeric", seed = 1000)

#convert character variables to factor class - needed to continue
outlinedataMNAR$Genus <- as.factor(outlinedataMNAR$Genus)
outlinedataMNAR$Species <- as.factor(outlinedataMNAR$Species)
outlinedataMNAR$System_Period <- as.factor(outlinedataMNAR$System_Period)
outlinedataMNAR$Order <- as.factor(outlinedataMNAR$Order)
outlinedataMNAR$Family <- as.factor(outlinedataMNAR$Family)


######MISSING DATASET 3 - PRINCIPAL COMPONENTS
PCdata <- read.csv("Missingdatatest3_PCs.csv")
PCdataNA <- PCdata

#convert proportion of data to NAs, where p is the proportion - added NAs only to numeric variables
PCdataNA <- mlim.na(PCdata, p = 0.5, stratify = TRUE, classes = "numeric", seed = 1000)

#convert character variables to factor class - needed to continue
PCdataMNAR$Genus <- as.factor(PCdataMNAR$Genus)
PCdataMNAR$Species <- as.factor(PCdataMNAR$Species)
PCdataMNAR$System_Period <- as.factor(PCdataMNAR$System_Period)
PCdataMNAR$Order <- as.factor(PCdataMNAR$Order)
PCdataMNAR$Family <- as.factor(PCdataMNAR$Family)


######MISSING DATASET 4 - TRADITIONAL MORPHOMETRIC MEASUREMENTS from dataset of moulting information (hence name 'moultdata')
moultdata <- read.csv("Missingdatatest4_Moults.csv")
moultdataNA <- moultdata

#convert proportion of data to NAs, where p is the proportion. Can do total dataset or each variable individually
moultdataNA$Order <- mlim.na(moultdata$Order, p = 0.5, stratify = TRUE, seed = 10)
moultdataNA$Family <- mlim.na(moultdata$Family, p = 0.5, stratify = TRUE, seed = 11)
moultdataNA$Country <- mlim.na(moultdata$Country, p = 0.5, stratify = TRUE, seed = 12)
moultdataNA$Age <- mlim.na(moultdata$Age, p = 0.5, stratify = TRUE, seed = 13)
moultdataNA$Pygidium <- mlim.na(moultdata$Pygidium, p = 0.5, stratify = TRUE, seed = 14)
moultdataNA$Suture <- mlim.na(moultdata$Suture, p = 0.5, stratify = TRUE, seed = 15)
moultdataNA$Genal_Spines <- mlim.na(moultdata$Genal_Spines, p = 0.5, stratify = TRUE, seed = 16)
moultdataNA$Axial_Spines <- mlim.na(moultdata$Axial_Spines, p = 0.5, stratify = TRUE, seed = 17)
moultdataNA$Pygidial_Spines <- mlim.na(moultdata$Pygidial_Spines, p = 0.5, stratify = TRUE, seed = 18)
moultdataNA$Eyes <- mlim.na(moultdata$Eyes, p = 0.5, stratify = TRUE, seed = 19)
moultdataNA$Segment <- mlim.na(moultdata$Segment, p = 0.5, stratify = TRUE, seed = 20)
moultdataNA$Thorax_Width <- mlim.na(moultdata$Thorax_Width, p = 0.5, stratify = TRUE, seed = 21)
moultdataNA$Thorax_Length <- mlim.na(moultdata$Thorax_Length, p = 0.5, stratify = TRUE, seed = 22)
moultdataNA$Anterior_Thorax_Width <- mlim.na(moultdata$Anterior_Thorax_Width, p = 0.5, stratify = TRUE, seed = 23)
moultdataNA$Pygidium_Length <- mlim.na(moultdata$Pygidium_Length, p = 0.5, stratify = TRUE, seed = 24)
moultdataNA$Cranidium_Width <- mlim.na(moultdata$Cranidium_Width, p = 0.5, stratify = TRUE, seed = 25)
moultdataNA$Cranidium_Length <- mlim.na(moultdata$Cranidium_Length, p = 0.5, stratify = TRUE, seed = 26)
moultdataNA$TBL <- mlim.na(moultdata$TBL, p = 0.5, stratify = TRUE, seed = 27)

#convert character variables to factor class - needed to continue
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



# Add artificial missing data - missing not-at-random (MNAR)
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



# SINGLE IMPUTATION - change dataset name to whichever desired
# ===============================================================================
# mlim
MLIM <- mlim(PCdataMNAR, m=1, seed = 1000, tuning_time = 600, algos = "XGB")

#ROOT MEAN SQUARE ERROR: by comparing to original dataset - mlim package let's us easily do this
print(MLIMerror <- mlim.error(MLIM, PCdataMNAR, PCdata))
write.csv(MLIM, "Missingdatatest4_moults_MNAR_postimputationMLIMsingle0.05p_0.558error.csv") #write the imputed dataset, whichever that is


# kNN Imputation with VIM
kNN <- kNN(PCdataMAR, imp_var=FALSE)
print(kNNerror <- mlim.error(kNN, PCdataMAR, PCdata))
write.csv(kNN, "Missingdatatest3_PCs_postimputationkNNsingle0.1p_1.03error.csv")


# MICE
MC <- mice(occurrencedataMAR, m=1, maxit = 10, remove.collinear = FALSE, seed = 1000, method = 'sample')
MC2 <- complete(MC)
print(MCerror <- mlim.error(MC2, occurrencedataMAR, occurrencedata))
write.csv(MC2, "Missingdatatest1_PBDB_MAR_postimputationMICEsingle0.5p10iter_1.42error_sample_rerun.csv")


# Random Forest, but package missRanger due to limitations of missForest. Predictive mean matching caused categorical variables to fail to be imputed
set.seed(1000)
mR <- missRanger(outlinedataNA, num.trees = 100)
print(mRerror <- mlim.error(mR, outlinedataNA, outlinedata))
write.csv(mR, "Missingdatatest2_Outlines_postimputationmissranger0.7p_0.0871error.csv")


### MIDASPY USED FOR MIDAS IMPUTATION - R version didn't work. Also need to import dataset and get RMSE as above.


# plots for comparing time taken and RMSE for each imputation method at p=0.1
# ===============================================================================

# compare time taken for tests, using the p=0.1 datasets:
test <- c('MIDASpy', 'mlim', 'kNN', 'MICE', 'randomforest')
timePBDB <- c(27, 42, 4, 694, 0)
timeOutline <- c(2, 60, 3, 0, 10)
timePC <- c(1, 1, 0.1, 40, 0.1)
timeMoult <- c(0.1, 7, 0.1, 7, 1)

timedata <- data.frame(test, timePBDB, timeOutline, timePC, timeMoult)

ggplot(timedata, aes(x=reorder(test,-timeMoult), y=timeMoult, fill = as.factor(test))) + geom_bar(stat = "identity") +
  theme_bw() + theme(axis.text = element_text(size = 15), axis.title = element_text(size = 15), legend.position = "none") + 
  scale_fill_brewer(palette = "Set2") + geom_text(aes(label = timeMoult, vjust = 1.5,  size = 9)) + xlab("Test") + ylab("Time taken (min)")

#errors at p=0.1
errorPBDB <- c(4.02, 0.494, 0.280, 2.26, 0)
errorOutline <- c(0.0931, 0.167, 0.129, 0, 0.0354)
errorPC <- c(1.16, 0.696, 0.752, 3.291, 0.766)
errorMoult <- c(0.703, 0.216, 0.485, 2.67, 0.274)

errordata <- data.frame(test, errorPBDB, errorOutline, errorPC, errorMoult)

ggplot(timedata, aes(x=reorder(test,-errorMoult), y=errorMoult, fill = as.factor(test))) + geom_bar(stat = "identity") +
  theme_bw() + theme(axis.text = element_text(size = 15), axis.title = element_text(size = 15), legend.position = "none") + 
  scale_fill_brewer(palette = "Set2") + geom_text(aes(label = errorMoult, vjust = 1.5,  size = 9)) + xlab("Test") + ylab("Error (NRMSE)")



# Tests of efficacy by down-stream analyses of imputed datasets and comparing against original analyses
# Change the dataset names used as desired
# ===============================================================================

###DATASET 1

#order counts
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


###diversity through time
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


####also use palaeorotate from palaeoverse to check the coordinates
#rotate occurrences back to Ordovician with paleomap model
data1originalplace <- palaeorotate(occdf = data1original, age = "max_ma", lng = "lng", lat = "lat", method = "point", model = "PALEOMAP")
data1knnMARplace <- palaeorotate(occdf = data1knnMAR, age = "max_ma", lng = "lng", lat = "lat", method = "point", model = "PALEOMAP")
data1midasMARplace <- palaeorotate(occdf = data1midasMAR, age = "max_ma", lng = "lng", lat = "lat", method = "point", model = "PALEOMAP")
data1knnMNARplace <- palaeorotate(occdf = data1knnMNAR, age = "max_ma", lng = "lng", lat = "lat", method = "point", model = "PALEOMAP")
data1midasMNARplace <- palaeorotate(occdf = data1midasMNAR, age = "max_ma", lng = "lng", lat = "lat", method = "point", model = "PALEOMAP")

data1miceMARplace <- palaeorotate(occdf = data1miceMAR, age = "max_ma", lng = "lng", lat = "lat", method = "point", model = "PALEOMAP")
data1mlimMARplace <- palaeorotate(occdf = data1mlimMAR, age = "max_ma", lng = "lng", lat = "lat", method = "point", model = "PALEOMAP")
data1mrangerMARplace <- palaeorotate(occdf = data1mrangerMAR, age = "max_ma", lng = "lng", lat = "lat", method = "point", model = "PALEOMAP")
data1miceMNARplace <- palaeorotate(occdf = data1miceMNAR, age = "max_ma", lng = "lng", lat = "lat", method = "point", model = "PALEOMAP")
data1mlimMNARplace <- palaeorotate(occdf = data1mlimMNAR, age = "max_ma", lng = "lng", lat = "lat", method = "point", model = "PALEOMAP")
data1mrangerMNARplace <- palaeorotate(occdf = data1mrangerMNAR, age = "max_ma", lng = "lng", lat = "lat", method = "point", model = "PALEOMAP")

write.csv(data1originalplace, "./datasets/Results-comparisonplots/Dataset1_original_paleomap.csv")
write.csv(data1knnMARplace, "./datasets/Results-comparisonplots/Dataset1_kNNMAR_paleomap.csv")
write.csv(data1midasMARplace, "./datasets/Results-comparisonplots/Dataset1_midasMAR_paleomap.csv")
write.csv(data1knnMNARplace, "./datasets/Results-comparisonplots/Dataset1_kNNMNAR_paleomap.csv")
write.csv(data1midasMNARplace, "./datasets/Results-comparisonplots/Dataset1_midasMNAR_paleomap.csv")

write.csv(data1miceMARplace, "./datasets/Results-comparisonplots/Dataset1_miceMAR_paleomap.csv")
write.csv(data1mlimMARplace, "./datasets/Results-comparisonplots/Dataset1_mlimMAR_paleomap.csv")
write.csv(data1mrangerMARplace, "./datasets/Results-comparisonplots/Dataset1_mrangerMAR_paleomap.csv")
write.csv(data1miceMNARplace, "./datasets/Results-comparisonplots/Dataset1_miceMNAR_paleomap.csv")
write.csv(data1mlimMNARplace, "./datasets/Results-comparisonplots/Dataset1_mlimMNAR_paleomap.csv")
write.csv(data1mrangerMNARplace, "./datasets/Results-comparisonplots/Dataset1_mrangerMNAR_paleomap.csv")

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

data1miceMARplace <- ggplot(data1miceMARplace) + geom_point(aes(x = max_ma, y = p_lat, alpha = 1/100)) + coord_geo(dat = "stages", xlim = c(443, 490), ylim = c(-90, 31)) + theme_classic() + theme(axis.text = element_text(size = 10), axis.title = element_text(size = 10), plot.title = element_text(size = 12), legend.position = "none") + ylab("Palaeolatitude (\u00B0)") + xlab("Time (Ma)") + ggtitle("mice MAR data")

data1mlimMARplace <- ggplot(data1mlimMARplace) + geom_point(aes(x = max_ma, y = p_lat, alpha = 1/100)) + coord_geo(dat = "stages", xlim = c(443, 490), ylim = c(-90, 31)) + theme_classic() + theme(axis.text = element_text(size = 10), axis.title = element_text(size = 10), plot.title = element_text(size = 12), legend.position = "none") + ylab("Palaeolatitude (\u00B0)") + xlab("Time (Ma)") + ggtitle("mlim MAR data")

data1mrangerMARplace <- ggplot(data1mrangerMARplace) + geom_point(aes(x = max_ma, y = p_lat, alpha = 1/100)) + coord_geo(dat = "stages", xlim = c(443, 490), ylim = c(-90, 31)) + theme_classic() + theme(axis.text = element_text(size = 10), axis.title = element_text(size = 10), plot.title = element_text(size = 12), legend.position = "none") + ylab("Palaeolatitude (\u00B0)") + xlab("Time (Ma)") + ggtitle("missRanger MAR data")

data1miceMNARplace <- ggplot(data1miceMNARplace) + geom_point(aes(x = max_ma, y = p_lat, alpha = 1/100)) + coord_geo(dat = "stages", xlim = c(443, 490), ylim = c(-90, 31)) + theme_classic() + theme(axis.text = element_text(size = 10), axis.title = element_text(size = 10), plot.title = element_text(size = 12), legend.position = "none") + ylab("Palaeolatitude (\u00B0)") + xlab("Time (Ma)") + ggtitle("mice MNAR data")

data1mlimMNARplace <- ggplot(data1mlimMNARplace) + geom_point(aes(x = max_ma, y = p_lat, alpha = 1/100)) + coord_geo(dat = "stages", xlim = c(443, 490), ylim = c(-90, 31)) + theme_classic() + theme(axis.text = element_text(size = 10), axis.title = element_text(size = 10), plot.title = element_text(size = 12), legend.position = "none") + ylab("Palaeolatitude (\u00B0)") + xlab("Time (Ma)") + ggtitle("mlim MNAR data")

data1mrangerMNARplace <- ggplot(data1mrangerMNARplace) + geom_point(aes(x = max_ma, y = p_lat, alpha = 1/100)) + coord_geo(dat = "stages", xlim = c(443, 490), ylim = c(-90, 31)) + theme_classic() + theme(axis.text = element_text(size = 10), axis.title = element_text(size = 10), plot.title = element_text(size = 12), legend.position = "none") + ylab("Palaeolatitude (\u00B0)") + xlab("Time (Ma)") + ggtitle("missRanger MNAR data")

grid.arrange(data1miceMARplace, data1miceMNARplace, data1mlimMARplace, data1mlimMNARplace, data1mrangerMARplace, data1mrangerMNARplace, ncol = 2, nrow = 3, layout_matrix= rbind(c(1,1,2,2),c(3,3,4,4),c(5,5,6,6))) 

###DATASET 2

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

#momocs shape analysis
DS2coords<-as.matrix(data2mrangerMNAR[6:261])
DS2names<-DS2coords[,1]
DS2array<-array(DS2coords, dim = c(length(DS2coords[,1]),2,128))
DS2reordered<-aperm(DS2array, c(3,2,1))
DS2categories<-c("System_Period","Order","Family","Genus","Species")
DS2Age<-data2mrangerMNAR[,1]
DS2Order<-data2mrangerMNAR[,2]
DS2Family<-data2mrangerMNAR[,3]
DS2Genus<-data2mrangerMNAR[,4]
DS2Species<-data2mrangerMNAR[,5]
DS2TrilobitaStructureManual<-cbind(DS2Age,DS2Order,DS2Family,DS2Genus,DS2Species, colnames(DS2categories))
DS2TrilobitaStructureManualPasted<-paste(DS2TrilobitaStructureManual[,1], DS2TrilobitaStructureManual[,2], DS2TrilobitaStructureManual[,3],DS2TrilobitaStructureManual[,4],DS2TrilobitaStructureManual[,5],sep="_")
categories<-c("System_Period","Order","Family","Genus","Species")
DS2TrilobitaStructure<-lf_structure(DS2TrilobitaStructureManualPasted, names = categories, split = "_", trim.extension = FALSE)
DS2Out <- Out(DS2reordered, fac = DS2TrilobitaStructure)

#Procrustes to align and resize the data
DS2crust_finaldata <- fgProcrustes(DS2Out, coo = T)

#save all the plots
pdf(file = "./datasets/Results-comparisonplots/DS2mrangerMNAR_outlineplot.pdf", height = 6, width = 6)
outlineplot <- panel(DS2crust_finaldata)#, names = DS2crust_finaldata$Family)
dev.off()



###DATASET 3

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



###DATASET 4 - can compare any dataset variable of interest, like the below

#for example compare counts of thoracic segments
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

#or compare continuous measurement variables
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