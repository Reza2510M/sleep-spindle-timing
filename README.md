# Window Overlap and Candidate Timing in Sleep Spindle Detection
Reza Mahmoodi | Analysis archive v1.0.3

[Public GitHub repository](https://github.com/Reza2510M/sleep-spindle-timing) Â· [Zenodo archive (all versions)](https://doi.org/10.5281/zenodo.25189864)

Version 1.0.3 includes the complete Persian manuscript (PDF and Word) with its original software citation to v1.0.2. The manuscript is a research draft. The two analysis archives and numerical results are unchanged. The MIT license covers the project code. The manuscript is separate from that license.

To reproduce the Persian plots, extract SleepSpindle_Analysis.zip into a clean folder and copy figures_fa.ps1 there. On Windows with B Nazanin and Times New Roman installed, run ./figures_fa.ps1 in PowerShell with Python, NumPy and Pillow available. The output files gain7.png and compare7.png correspond to Figures 1 and 2.

Version 1.0.2 adds Review_Checks.zip for the eligible-event means in Table I and the matched-ceiling analysis in Table VII. Extract both archives in one directory and follow README.txt for these checks. The base archive is unchanged.

Download and extract SleepSpindle_Analysis.zip before running the commands below. Version 1.0.1 adds the project license and repository links. All analysis scripts and numerical outputs are unchanged from version 1.0.0.

## License
The original project code and its documentation are released under the MIT License (LICENSE). SUMO-derived code retains the upstream MIT notice in SUMO_LICENSE.txt. The source datasets and model weights are distributed by their respective providers under their own terms.

## Check the results

Run python summary.py for the A7 and SUMO results from the supplied aggregate tables. No waveform files are needed for this check. Use python fig.py and python fig2.py for the figures. The original project uses Windows fonts. For other systems, adjust the Times font path in fig.py.

## Reproduce from source data
Work in a copy of this directory. The scripts regenerate CSVs and figures in place. Use Python 3.12 and install the packages in requirements.txt. Run python analysis.py to generate coverage.csv (Tables I and II), python signals.py for Tables III and IV, python bench.py for Table V, then python grid.py and python reach.py for Table VI. Run python summary.py for detector comparisons. See below for data and checkpoint setup.

Sleep spindle window analysis
Use Python with numpy==2.3.5. To rebuild the chart install Pillow and provide Times New Roman in C:/Windows/Fonts or edit the font path in fig.py.
1. Run python analysis.py. It downloads MODA_GC (commit b92f73a5e106bb10aebdf629c57ae3a5aa99f51c) if moda.zip is absent. Source https://github.com/klacourse/MODA_GC . The printed totals are event count, eligible, regular, terminal-corrected and expected count. The final two values are mean regular coverage and conditional model coverage in percent. For each T, split nonempty eligible files in sorted order starting with development.
2. Obtain DatabaseSpindles.rar from https://doi.org/10.5281/zenodo.2650142 under the source terms. MD5 2f8a101194e133dd4324f21047dce579. Extract excerpt*.edf and Visual_scoring*.txt alongside signals.py with a RAR-compatible utility. Run python signals.py. Columns of printed results are overlap, [recall precision F1] in percent, mean range and number improving versus zero. CSV metrics are fractions. Phase is an index from zero through nine. rect=0 denotes Hann. The last two bootstrap lines give Hann gain and difference in gains.
3. Run python fig.py from this directory. The DREAMS score CSVs are included. The MODA record table is regenerated locally. No source waveforms are redistributed.

Revised detector comparison
Run scripts from the extracted directory. Use Python 3.12, numpy 2.3.5, scipy 1.15.3 and torch 2.6.0 CPU. Pillow is only needed for figures. Obtain the official code and checkpoint from https://github.com/dslaborg/sumo/tree/1f1a61c1f576245cb82be39e7548fba4fda79db5 and place the extracted repository at model/sumo-1f1a61c1f576245cb82be39e7548fba4fda79db5 . The inference adapter uses the original model architecture. See the upstream license and citation. Extract Automatic_detection_excerpt*.txt from the same DREAMS archive alongside the EDF and visual annotations.
Run python bench.py then python grid.py then python summary.py and python fig2.py. The benchmark and grid CSVs contain only summary scores. Native outputs are defined by the released settings, ranked scores and timing restrictions are study adaptations. Phase 0 through 9 indexes tenths of a grid step. No training or parameter fitting on DREAMS.
