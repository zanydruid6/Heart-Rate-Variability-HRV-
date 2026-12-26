<p align="center">
  <img src="cover.png" alt="Heart Rate Variability (HRV) cover" width="100%">
</p>

<h1 align="center">Heart Rate Variability (HRV)</h1>

<p align="center">
![Language](https://img.shields.io/badge/Language-MATLAB-orange)
![GitHub stars](https://img.shields.io/github/stars/zanydruid6/Heart-Rate-Variability-HRV-?style=social)
![GitHub forks](https://img.shields.io/github/forks/zanydruid6/Heart-Rate-Variability-HRV-?style=social)
![Last commit](https://img.shields.io/github/last-commit/zanydruid6/Heart-Rate-Variability-HRV-)
</p>

<p align="center">
  <strong>By Hafizur Rahman Chowdhury</strong> &middot; <a href="https://github.com/zanydruid6/Heart-Rate-Variability-HRV-">github.com/zanydruid6/Heart-Rate-Variability-HRV-</a>
</p>

---

## Overview

Heart rate variability analysis of approximately 24-hour Holter monitoring beat annotations in MATLAB. Sample indices (128 Hz) are converted to RR intervals, then analysed in the time domain, geometrically, and with a nonlinear Poincare plot. No artifact correction was applied, so the raw automated detection output is preserved.

## Features

- **Time-domain indices:** SDNN, SDANN (5-minute means), rMSSD, and pNN50
- **Geometric analysis:** NN interval histogram, robust against missing-beat artifacts
- **Nonlinear analysis:** Poincare plot with SD1 (short-term, vagal) and SD2 (long-term) interpretation
- **Diurnal rhythm:** longer RR intervals at night (23:00 to 07:00) with parasympathetic dominance, shorter intervals and sympathetic activation in daytime
- **Artifact observation:** missing beats appear as sharp spikes (doubled RR intervals)

## Tech Stack

| Area | Tools |
|---|---|
| Language | MATLAB R2023b or similar |
| Toolbox | Signal Processing Toolbox (optional, for filtering) |
| Data | Beat annotations from automated Holter monitoring, about 24 hours at 128 Hz |
| Key files | `A4Hafiz.m`, `A4_data.mat` |

## Results Reported in the Original Project

| Measure | Calculated | Reference range (healthy) |
|---|---|---|
| SDNN | 145.2 ms | 141 +/- 39 ms |
| SDANN | 128.1 ms | 127 +/- 35 ms |
| rMSSD | 29.5 ms | 27 +/- 12 ms |
| pNN50 | 4.1% | above 3% |

## How to Run

```bash
git clone https://github.com/zanydruid6/Heart-Rate-Variability-HRV-.git
```

1. Open MATLAB and navigate to the cloned folder.
2. Run `A4Hafiz.m` with `A4_data.mat` in the same folder to reproduce the preprocessing, indices, histogram, and Poincare plot.

## Repository Contents

- `A4Hafiz.m` - HRV analysis script
- `A4_data.mat` - beat annotation data
- `README.md` - project documentation

## Author

**Hafizur Rahman Chowdhury**
Medical Physics and Biomedical Instrumentation, Tampere University
GitHub: [@zanydruid6](https://github.com/zanydruid6)

## Disclaimer

This project is for educational and research purposes only. It is not a medical device and must not be used for clinical diagnosis, treatment, or patient care decisions. Always validate results with qualified professionals and appropriate clinical tools.
