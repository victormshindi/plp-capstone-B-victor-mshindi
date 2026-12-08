# Data Documentation

## Dataset
PaySim — Synthetic Financial Datasets for Fraud Detection.

Source: https://www.kaggle.com/datasets/ealaxi/paysim1

Date accessed: 7 December 2026.

The dataset contains 6,362,620 synthetic transaction records and 11
original columns. It represents simulated financial activity, not verified
transactions from actual customers.

## Licence and attribution
The Kaggle dataset page identifies the dataset licence as CC BY-SA 4.0.
Users should verify the current licence and attribution requirements on the
source page before redistributing the dataset.

## Data acquisition
The original CSV is approximately 470.67 MB. It was obtained through the
Kaggle dataset download mechanism. The raw CSV is not included in this
repository because of its size.

To obtain the data, visit the source link above and download the dataset.
Place the original CSV in `data/raw/`.

## Data fields
The source contains simulation step, transaction type, transaction amount,
origin and destination account identifiers, account balance fields,
fraud labels and a fraud-flag indicator.

## Ethics and privacy
PaySim is synthetic and does not represent verified personal financial
records. Account identifiers are synthetic identifiers, but they are
pseudonymised using SHA-256 before storage in the analytical database.

Raw account identifiers are not intended for publication. Pseudonymisation
is not the same as anonymisation. Published outputs use aggregate statistics
and avoid exposing individual account records.

The analysis does not claim to identify real people or real-world fraud.

## Known limitations
- Simulation steps are not actual calendar timestamps.
- Synthetic labels cannot independently establish real-world fraud.
- Balance inconsistencies are retained and documented rather than assumed
  to be errors.
- Results should not be generalised directly to real financial institutions.
