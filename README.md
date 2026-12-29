[![DOI](https://img.shields.io/badge/DOI-10.82901%2Fnemar.nm000877-blue)](https://doi.org/10.82901/nemar.nm000877)

# Spatiotemporal processing of real faces is supported by dissociable visual-sensing-modulated neural circuitry

This is a derivative dataset: a BIDS-NIRS conversion of the fNIRS part of a public Dryad release. The signals are changes in oxygenated (HbO) and deoxygenated (HbR) haemoglobin concentration as computed and released by the source authors. The release does not contain raw light intensities.

Twenty-one adults viewed the face of a real human partner or of a robot partner through a switchable glass divider, on two separate visits.

## At a glance

- Subjects: 21.
- Sessions: 41 (20 `ses-H`, 21 `ses-R`).
- Recordings: 318 SNIRF files, 15.33 hours in total.
- Task: `faceviewing`.
- Sampling frequency: 8.13 Hz (`SamplingFrequency` 8.13008 in every `*_nirs.json`).
- Channels per recording: 268, made of 134 HbO (`NIRSCWHBO`) and 134 HbR (`NIRSCWHBR`) channels.
- Device: Shimadzu LABNIRS.

## Labels

| Label | Meaning |
| --- | --- |
| `ses-H` | visit with the human partner |
| `ses-R` | visit with the robot partner |
| `acq-c1` | NF, no flicker: one 3200 ms face epoch per event |
| `acq-c2` | LF, long epochs with flicker: two 1600 ms epochs per event |
| `acq-c3` | SF, short epochs with flicker: four 800 ms epochs per event |
| `acq-c4` | XF, extra short epochs with flicker: eight 400 ms epochs per event |
| `run-1`, `run-2` | first and second run of the condition |

Epochs within an event are separated by 200 ms with the glass opaque. The labels come from the Dryad file names, which have the form `VISIT_ID_cCONDITION_rRUNID_fnirs.csv`. `H` and `R` name the visit type and not the visit order, which was counterbalanced. Subject numbers are the public numbers used in the release (01 to 21).

`trial_type` in `*_events.tsv` holds the trigger codes of the release: 2, 1088 and 4160. The Dryad README says that triggers "with a trigger value >0 and < 3000" indicate "the onset of the stimulus". It does not define the individual codes. Code 2 occurs once in every recording.

## Source

- Dataset: Hirsch, Joy; Kelley, Megan; Tiede, Mark; Zhang, Xian; Noah, J. Adam. "Spatiotemporal processing of real faces is supported by dissociable visual-sensing-modulated neural circuitry". Dryad, version 2, published 2025-07-09. DOI [10.5061/dryad.rv15dv4j4](https://doi.org/10.5061/dryad.rv15dv4j4), https://datadryad.org/dataset/doi:10.5061/dryad.rv15dv4j4
- Paper: "Spatiotemporal processing of real faces is modified by visual sensing". NeuroImage, 2025. DOI [10.1016/j.neuroimage.2025.121219](https://doi.org/10.1016/j.neuroimage.2025.121219)
- Licence: CC0-1.0, as stated on the Dryad record. The full text is in `LICENSE`.

## What was converted

Converted: the fNIRS signal tables of all 21 subjects, HbO and HbR columns, with their triggers. Values were not filtered, resampled, cropped or rescaled.

Not converted, and available from Dryad: the total-haemoglobin columns, the EEG and EEG event files, the eye-tracking files, and the fNIRS and EEG channel location files (MNI coordinates). The original source files are not included in this copy.

## Known issues

- Identical recordings: 35 pairs of SNIRF files (70 files) hold identical signal arrays. In 34 pairs, `run-1` and `run-2` of the same subject, session and condition are identical. The remaining pair crosses subjects: `sub-01_ses-R_task-faceviewing_acq-c1_run-1` and `sub-02_ses-R_task-faceviewing_acq-c4_run-1`. The pairs are listed in `code/identical_recordings.tsv`. Do not treat the members of a pair as independent data.
- Incomplete sessions: a full session has 8 recordings. `sub-02` `ses-R` has 1 recording (the one in the cross-subject pair above) and `sub-19` `ses-R` has 5. `sub-09` has no `ses-H`.
- The paper reports 20 participants per partner, while this copy has 21 `ses-R` folders because of the single `sub-02` `ses-R` recording.
- Units: `*_channels.tsv` lists `mM.cm`. The Dryad README gives no unit for the signal values, and the unit check in `code/qc/README` flags the magnitudes, so confirm the unit before any quantitative use.
- Optode positions are `n/a` in `*_optodes.tsv` and NaN in the SNIRF files. Source and detector numbers follow the 134 channels of the release and are not physical optode numbers; the paper describes 40 emitter-detector pairs.

## Participants and ethics

`participants.tsv` contains only `participant_id`. The paper reports 21 participants (11 female, mean age 35.6 years, range 20 to 68). It states: "All participants provided written consent according to the Yale Institutional Review Board as specified by Protocol # 1501,015,178."

## Other files

- `code/`: conversion scripts, quality checks and review notes, described in `code/README`.
- `derivatives/fnirs-montage/`: probe placement statements quoted from the source documentation.
- `derivatives/neuralreport/`: automated signal quality report.


## Quality-control and dataset notes

- **Duplicate recording groups:** the 35 pairs are listed in `code/identical_recordings.tsv`.
- **Experimental protocol and conditions:** See the companion publication cited in `ReferencesAndLinks` for full stimulus and condition definitions.
- **Hemoglobin scaling:** Converted SNIRF hemoglobin/amplitude signals retain upstream units; see `derivatives/neuralreport/` for automated signal-quality checks.
