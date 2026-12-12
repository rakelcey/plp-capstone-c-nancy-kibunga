
import pandas as pd


def clean_dataframe(df, table_name="dataset", key_columns=None):
    """
    Remove duplicate records and return a cleaned DataFrame
    together with a cleaning log.

    Missing values are retained for further analysis.
    """

    cleaned_df = df.copy()

    initial_rows = len(cleaned_df)
    missing_values = int(cleaned_df.isna().sum().sum())

    # Check for duplicate records
    if key_columns:
        duplicates = int(
            cleaned_df.duplicated(subset=key_columns).sum()
        )
        cleaned_df = cleaned_df.drop_duplicates(
            subset=key_columns
        )
    else:
        duplicates = int(cleaned_df.duplicated().sum())
        cleaned_df = cleaned_df.drop_duplicates()

    final_rows = len(cleaned_df)

    cleaning_log = {
        "table": table_name,
        "initial_rows": initial_rows,
        "duplicates_found": duplicates,
        "duplicates_removed": initial_rows - final_rows,
        "final_rows": final_rows,
        "missing_values_retained": missing_values
    }

    return cleaned_df, cleaning_log

