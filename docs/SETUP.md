# Local setup (Windows PowerShell)

Open the extracted HOMIGO-Analytics-360 folder in VS Code. Use Python 3.11/3.12.
```powershell
py -3.11 -m venv .venv
.\.venv\Scripts\python.exe -m pip install --upgrade pip
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
.\.venv\Scripts\python.exe -m jupyterlab
```
Run each notebook independently from top to bottom; setup cells find the project root and create outputs/charts. Notebook outputs have been cleared for Git; original executed notebooks are retained in private_reference. Re-running saves figures locally.

## Private data
The delivered ZIP retains nine cleaned CSVs in 02_data_cleaning/cleaned_csvs and the SQLite database in 03_sql_database. Do not publish them until data rights/privacy are confirmed. A GitHub clone intentionally lacks these files. Obtain authorized copies from the source manifest. The earlier original raw files are absent from this project ZIP. For a full rebuild, obtain the exact seven listed original source filenames into data/raw/original/ (GeoNames IN.txt extracted and renamed geonames_india_original.tsv; original CSV naming listed in manifest). Source versions may change and won't necessarily reproduce the historical counts. Do not scrape or bypass source restrictions.

```powershell
.\.venv\Scripts\python.exe 02_data_cleaning\clean_data.py
.\.venv\Scripts\python.exe 06_predictive_analytics\predictive_models.py
```
Before running the cleaning script back up supplied outputs: it rewrites cleaned CSVs and profiling/quality reports. To point at another raw root (the folder containing original/), set `$env:HOMIGO_RAW_ROOT = 'C:\path\to\HOMIGO_Pune_Data'`. The source manifest is historical metadata; revise it if using different versions.

## SQLite
```powershell
.\.venv\Scripts\python.exe -c "import sqlite3; c=sqlite3.connect('03_sql_database/homigo_pune.db'); print(c.execute('SELECT COUNT(*) FROM rera_projects').fetchone())"
```
Use SQLite DB Browser or Python sqlite3 to run individual analytical queries. For MySQL run 01_schema_mysql.sql against a local server, import CSVs in FK order (source_manifest, dimensions, then fact tables), and adapt SQLite-specific expressions such as julianday to MySQL DATEDIFF. Verify the schema and imports before views/procedures; the MySQL engine was not tested in this packaging run. CSV column order differs from schema for some tables: map by column name and convert empty fields to NULL.

## BI
Open 05_power_bi/HOMIGO_Intelligence_Dashboard.html locally with internet access. Power BI Desktop is a separate manual build: create relationships, import nine CSVs, adapt File.Contents paths and paste each M query independently, then add DAX. No PBIX is supplied.
