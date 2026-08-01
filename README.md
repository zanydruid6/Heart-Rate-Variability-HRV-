
## Requirements

- MATLAB R2023b (or similar)
- Signal Processing Toolbox (optional for filtering)

## Methodology

### 1. Data Acquisition
- **Recording Duration**: ~24 hours
- **Sampling Frequency**: 128 Hz
- **Data Type**: Beat annotations (sample indices) from automated Holter monitoring

### 2. Preprocessing
- Converted sample indices to temporal scale (seconds) using sampling frequency
- Calculated RR intervals as first-order difference of beat timestamps
- Converted intervals to milliseconds for clinical interpretation
- **Note**: No artifact correction applied (raw automated detection output preserved)

### 3. Time-Domain Analysis

| Index | Description | Clinical Significance |
|-------|-------------|----------------------|
| **SDNN** | Standard deviation of NN intervals | Total HRV power |
| **SDANN** | SD of 5-minute mean NN intervals | Long-term circadian variations |
| **rMSSD** | Root mean square of successive differences | Parasympathetic (vagal) activity |
| **pNN50** | Percentage of adjacent NN intervals >50ms | Additional vagal tone marker |

### 4. Geometric Analysis
- **NN Histogram**: Sample density distribution of NN intervals
- **Visualization**: Unimodal distribution with slight skew
- **Advantage**: Robust against missing beat artifacts (triangular methods)

### 5. Non-Linear Analysis
- **Poincare Plot**: Each RR interval plotted against the subsequent interval
- **Interpretation**: 
  - Width (SD1): Short-term variability (vagal modulation)
  - Length (SD2): Long-term variability (total HRV)
- **Healthy Pattern**: Comet-shaped distribution along identity line

## Results

### Key Findings

| Measure | Calculated | Reference Range (Healthy) |
|---------|------------|--------------------------|
| **SDNN** | 145.2 ms | 141 ± 39 ms |
| **SDANN** | 128.1 ms | 127 ± 35 ms |
| **rMSSD** | 29.5 ms | 27 ± 12 ms |
| **pNN50** | 4.1% | >3% |

### Diurnal Rhythm
- **Night-time (23:00-07:00)**: Longer RR intervals, parasympathetic dominance
- **Daytime**: Shorter RR intervals, sympathetic activation, rapid fluctuations

### Artifact Detection
- "Missing beats" observed as sharp spikes (doubling of RR intervals)
- Geometric methods proved robust against these automated detection errors

## Usage

1. Clone the repository:
```bash
git clone https://github.com/zanydruid6/hrv-analysis.git
