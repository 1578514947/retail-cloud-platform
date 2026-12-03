
from pathlib import Path
import csv

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / "data" / "sample"


def inspect_data():

    for file in sorted(DATA.glob("*.csv")):

        with open(
            file,
            encoding="utf-8-sig",
            newline=""
        ) as f:

            reader = csv.reader(f)

            columns = next(reader)
            row_count = sum(1 for row in reader)

            size_mb = file.stat().st_size / (1024 ** 2)

            print(f"\nFile: {file.name}")
            print(f"Rows: {row_count:,}")
            print(f"Size: {size_mb:.2f} MB")
            print(f"Columns: {columns}")
            print("-" * 50)


if __name__ == "__main__":
    inspect_data()
