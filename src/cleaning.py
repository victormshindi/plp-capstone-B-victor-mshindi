import pandas as pd


def clean_paysim_data(data):
    """Validate and clean the original PaySim transaction columns."""

    source_columns = [
        "step", "type", "amount", "nameOrig",
        "oldbalanceOrg", "newbalanceOrig", "nameDest",
        "oldbalanceDest", "newbalanceDest",
        "isFraud", "isFlaggedFraud"
    ]

    missing_columns = [
        col for col in source_columns if col not in data.columns
    ]

    if missing_columns:
        raise ValueError(f"Missing required columns: {missing_columns}")

    cleaned = data[source_columns].copy()

    original_types = cleaned["type"].copy()
    cleaned["type"] = (
        cleaned["type"].astype("string").str.strip().str.upper()
    )

    standardised_types = int(
        (original_types.astype("string") != cleaned["type"]).sum()
    )

    numeric_columns = [
        "step", "amount", "oldbalanceOrg", "newbalanceOrig",
        "oldbalanceDest", "newbalanceDest",
        "isFraud", "isFlaggedFraud"
    ]

    for column in numeric_columns:
        cleaned[column] = pd.to_numeric(
            cleaned[column], errors="raise"
        )

    valid_types = {
        "PAYMENT", "TRANSFER", "CASH_OUT", "DEBIT", "CASH_IN"
    }

    if not cleaned["type"].isin(valid_types).all():
        raise ValueError("Unexpected transaction type found.")

    for column in ["isFraud", "isFlaggedFraud"]:
        if not cleaned[column].isin([0, 1]).all():
            raise ValueError(f"Invalid values found in {column}.")

    if cleaned.isnull().sum().sum() > 0:
        raise ValueError("Missing values found. Investigate before cleaning.")

    duplicates_removed = int(cleaned.duplicated().sum())
    cleaned = cleaned.drop_duplicates().copy()

    cleaning_log = pd.DataFrame([
        {
            "operation": "Select original source columns",
            "records_affected": 0,
            "description": "Excluded diagnostic columns."
        },
        {
            "operation": "Standardise transaction types",
            "records_affected": standardised_types,
            "description": "Trimmed whitespace and converted to uppercase."
        },
        {
            "operation": "Numeric type validation",
            "records_affected": 0,
            "description": "Validated numeric columns without coercing errors."
        },
        {
            "operation": "Remove exact duplicates",
            "records_affected": duplicates_removed,
            "description": "Removed exact duplicate transaction records."
        }
    ])

    return cleaned, cleaning_log
