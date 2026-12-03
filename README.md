# FastICA-based removal of ocular and muscular artifacts in EEG

MATLAB code for the paper "FastICA-Based Identification and Removal of Ocular
and Muscular Artifacts in EEG Signals: Time-Frequency Analysis and Validation
Through Brain Rhythm Preservation" (J. A. Larrea Mosquera, Universidad CEU San Pablo).

The eye-movement recording of subject A01T (BCI Competition IV, data set 2a) is
preprocessed, separated with FastICA, the ocular components are identified with
the EOG channels and removed, and the result is evaluated in time and frequency.

## Requirements
- MATLAB (R2024b was used)
- EEGLAB with the BioSig extension (only to read the GDF file in data1)
- FastICA package for MATLAB, version 2.5 (Aalto University), added to the path

## Data
Download A01T.gdf from the BCI Competition IV website (data set 2a):
https://bbci.de/competition/iv/
The scripts expect this folder structure:
    matlab/      <- these scripts (run them from here)
    datasets/    <- BCICIV_2a_gdf/A01T.gdf and the .mat files the scripts create

## Order of execution
1. data1 to data6: convert the data, first plots, eye recordings, spectra
2. prep1 to prep3: missing samples, 1 Hz high-pass filter, segment for ICA
3. ica1 to ica5: FastICA, components, eye identification, removal, PSD criterion
4. eval1 to eval3: EEG-EOG correlation, alpha preservation, muscle test
5. fig1: exports the four figures of the paper

Each script loads what the previous ones saved in datasets/.
