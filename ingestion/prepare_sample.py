
from pathlib import Path
from itertools import islice
import csv
import shutil

# Project directory
ROOT = Path(__file__).resolve().parents[1]

SOURCE = ROOT / "data" / "original"
TARGET = ROOT / "data" / "sample"

SAMPLE_SIZE = 10000

DIMENSION_FILES = [
    "categories.csv",
    "cities.csv",
    "countries.csv",
    "customers.csv",
    "employees.csv",
    "products.csv"
]


def prepare_sample():

    TARGET.mkdir(parents=True, exist_ok=True)

    # Check that all required files exist
    for name in DIMENSION_FILES + ["sales.csv"]:
        if not (SOURCE / name).is_file():
            raise FileNotFoundError(SOURCE / name)

    # Copy all dimension files
    for name in DIMENSION_FILES:
        shutil.copy2(SOURCE / name, TARGET / name)
        print(f"Copied: {name}")

    # Extract the first 10,000 sales records
    with open(
        SOURCE / "sales.csv",
        encoding="utf-8-sig",
        newline=""
    ) as src:

        with open(
            TARGET / "sales.csv",
            "w",
            encoding="utf-8",
            newline=""
        ) as dst:

            reader = csv.reader(src)
            writer = csv.writer(dst)

            # Preserve column names
            writer.writerow(next(reader))

            # Preserve the first 10,000 records
            rows = list(islice(reader, SAMPLE_SIZE))
            writer.writerows(rows)

    print(f"Prepared sales.csv: {len(rows):,} rows")
    print("Sample dataset is ready.")


if __name__ == "__main__":
    prepare_sample()
