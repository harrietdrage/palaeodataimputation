R project containing the draft manuscript, code, and data for:
Drage, H.B. 2026. Palaeontological data imputation and method performance using standard computing power.

R script:
- .datasets/DataImputation_Drage_RScript.R
Contains code used for all of the analyses presented in the manuscript, written entirely by the author.
Includes addition of missing data, imputation of missing data, calculation of root mean square error values, and comparison analyses and plots for each of the four datasets.

Raw data files (see manuscript for full details):
- .datasets/Missingdatatest1_PBDB_USE.csv
The raw dataset 1 of occurrences downloaded and cleaned from the PBDB, used for dataset 1 analyses (Trilobita, Ordovician).

- .datasets/PBDB_trilobites_Ordovician_6.11.24_cleaned.csv
The original dataset downloaded from the PBDB on 6.11.2024, retaining the full download metadata, with any entries not assigned to genus-level removed.

- .datasets/Missingdatatest2_outlines.csv
The raw dataset 2, geometric morphometric landmarks originally published by Drage & Pates (2024) doi: 10.1038/s42003-024-07221-2

- .datasets/Missingdatatest3_PCs.csv
The raw dataset 3, geometric morphometric principal components coordinates derived from dataset 2 above and originally published by Drage & Pates (2024) doi: 10.1038/s42003-024-07221-2

- .datasets/Missingdatatest4_Moults.csv
The raw dataset 4, modified from that originally published by Drage (2019) doi: 10.26879/940 and Drage (2024) doi: 10.26879/1265

- .datasets/Datasets-addedNA
Folder containing 56 .csv files that represent each of the four datasets above with missing data generated.
For each dataset there are 14 files: 7 for which Missing At Random (MAR) data were generated, and 7 for which Missing Not At Random (MNAR) data were generated.
For each MAR and MNAR version the missing data were generated at a different proportion: p = 0.05, 0.1, 0.2, 0.3, 0.4, 0.5 and 0.7.

Supplementary files:
- .datasets/Results-imputeddataMAR/USE_datasets_MAR
Folder containing 134 .csv files that are the resulting imputed datasets for each of the 4 datasets above, with each of the 7 missingness proportions, with imputation carried out by each of the 5 methods (mice, MIDASpy, kNN, mlim, missranger).
Missing data for these files were Missing At Random (MAR).
The files pertaining to dataset 2 imputed using mlim are missing because this method was not successful for this dataset.
All details for dataset type, missingness proportion, imputation method, and resulting RMSE are given in the filenames.

- .datasets/Results-imputeddataMNAR/USE_datasets_MNAR
Folder containing 134 .csv files that are the resulting imputed datasets for each of the 4 datasets above, with each of the 7 missingness proportions, with imputation carried out by each of the 5 methods (mice, MIDASpy, kNN, mlim, missranger).
Missing data for these files were Missing Not At Random (MNAR).
The files pertaining to dataset 2 imputed using mlim are missing because this method was not successful for this dataset.
All details for dataset type, missingness proportion, imputation method, and resulting RMSE are given in the filenames.

- .datasets/Results-comparisonplots/Errordataset1.csv + dataset2, 3, 4
.csv files collating the RMSE values calculated for each imputation method at each missingness proportion for each of the 4 datasets, for both MAR and MNAR data.

- .datasets/Results-comparisonplots/bodysizeMARplots.csv
Collated data for thoracic width and total body length (in mm) for dataset 4. 
Contains results for the original complete dataset and results for each imputation method on the MAR incomplete dataset.

- .datasets/Results-comparisonplots/Dataset1_kNNMAR_paleomap.csv
  .datasets/Results-comparisonplots/Dataset1_kNNMNAR_paleomap.csv
Results of palaeogeographical analysis of dataset 1 using palaeoverse package - contains sampled coordinates and palaeorotated coordinates using PALEOMAP model.
Result files for the MAR and MNAR dataset 1, imputed using kNN.

- .datasets/Results-comparisonplots/Dataset1_midasMAR_paleomap.csv
  .datasets/Results-comparisonplots/Dataset1_midasMNAR_paleomap.csv
Results of palaeogeographical analysis of dataset 1 using palaeoverse package - contains sampled coordinates and palaeorotated coordinates using PALEOMAP model.
Result files for the MAR and MNAR dataset 1, imputed using MIDASpy.

- .datasets/Results-comparisonplots/Dataset1_original_paleomap.csv
Results of palaeogeographical analysis of dataset 1 using palaeoverse package - contains sampled coordinates and palaeorotated coordinates using PALEOMAP model.
Results for the original, complete dataset with no imputation.

- .datasets/Results-comparisonplots/Dataset1_PBDB_ordercounts_MAR.csv
  .datasets/Results-comparisonplots/Dataset1_PBDB_ordercounts_MNAR.csv
Results for frequency of occurrences in each trilobite order for dataset 1 - contains the original results (complete dataset, no imputation), and the results imputed by each of the 5 methods.
Result files for the MAR and MNAR dataset 1.

- .datasets/Results-comparisonplots/Dataset4_Moults_MAR_segmentcounts.csv
  .datasets/Results-comparisonplots/Dataset4_Moults_MNAR_segmentcounts.csv
Results for frequency of occurrences in each count of thoracic segments for dataset 4 - contains the original results (complete dataset, no imputation), and the results imputed by each of the 5 methods.
Result files for the MAR and MNAR dataset 4.

- .datasets/Results-comparisonplots/DS2outlinespanel.pdf
Results for dataset 2 - original trilobite cephalon outlines and those imputed by missranger and MIDASpy for MAR and MNAR data.
Presented in Figure X in the manuscript.

- .datasets/Results-comparisonplots/DS3pcplot.pdf
Results for dataset 3 - original morphospace with plotted trilobite taxa and those imputed by missranger and mice for MAR and MNAR data.
Presented in Figure X in the manuscript.

- .datasets/Results-comparisonplots/

- .datasets/Results-comparisonplots/

- .datasets/Results-comparisonplots/

