# NBA Oracle Database Project

This project builds and demonstrates a small NBA-themed relational database in
**Oracle**. It includes:

- an ER-based schema (tables + constraints)
- triggers (automatic population/updates)
- stored procedures
- example SQL queries
- a Jupyter notebook that creates the schema, loads data from CSV, and runs
  queries

**Runtime model:** Oracle runs in **Docker**, while **JupyterLab runs locally** and connects to the database via `localhost`.

---

## ER Diagram

![ER Diagram](DBS/docs/er_diagram.png)

---

## Data

The original raw dataset was sourced from an NBA dataset on **Kaggle**
(exact link not available anymore). The CSV files included in this repository
were cleaned/normalized for this project.

---

## Repository structure

```text
.
├── DBS/
│   ├── csv_data/
│   │   ├── ER_Arena.csv
│   │   ├── ER_Games.csv
│   │   ├── ER_Players_Team_ID.csv
│   │   ├── ER_Stats.csv
│   │   └── ER_Team.csv
│   ├── docs/
│   │   └── er_diagram.png
│   ├── scripts/
│   │   ├── nba_create.sql
│   │   ├── nba_dropping.sql
│   │   ├── nba_insert.sql
│   │   ├── nba_procedure.sql
│   │   ├── nba_queries.sql
│   │   └── nba_trigger.sql
│   └── main.py
├── main.ipynb
├── docker-compose.yml
├── .env.example
└── .gitignore
```

Notes:
- `main.ipynb` is the primary entry point.

---

## Requirements

### System
- **Docker Desktop** (Windows/macOS) or Docker Engine (Linux)
- **Python 3.x**

### Python packages (local)
Install these locally (on the host machine):

- `jupyterlab`
- `pandas`
- `oracledb`

Install via:

```bash
pip install jupyterlab pandas oracledb
```

---

## Setup & Run (Oracle in Docker, Jupyter local)

### 1) Start Oracle in Docker

From the repository root (where `docker-compose.yml` is located):

```bash
docker compose up -d
```

First startup can take a few minutes.

---

### 2) Configure environment variables (for the notebook)

The notebook reads connection settings from these environment variables:

- `ORACLE_USER`
- `ORACLE_PASSWORD`
- `ORACLE_DSN`

The default DSN for Oracle Free (as used in this project) is:

- `localhost:1521/FREEPDB1`

Because we are **not** using `python-dotenv`, you must set these variables in
your shell **before** launching JupyterLab.

#### Windows PowerShell

```powershell
$env:ORACLE_USER="nba"
$env:ORACLE_PASSWORD="your_password_here"
$env:ORACLE_DSN="localhost:1521/FREEPDB1"
jupyter lab
```

---

### 3) Open and run the notebook

In JupyterLab, open `main.ipynb` and run cells from top to bottom.

The notebook performs the following steps:

1. Connects to Oracle
2. Drops existing tables (if present) using `scripts/nba_dropping.sql`
3. Creates tables using `scripts/nba_create.sql`
4. Creates triggers using `scripts/nba_trigger.sql`
5. Creates procedures using `scripts/nba_procedure.sql`
6. Loads data from CSVs in `DBS/csv_data/`
7. Runs sample queries from `scripts/nba_queries.sql`

---

## SQL scripts overview

- `scripts/nba_dropping.sql`  
  Drops tables safely (ignores "table does not exist").

- `scripts/nba_create.sql`  
  Creates the schema:
  `Team`, `Player`, `Stats`, `Arena`, `Game`, `participate`, `mentor`.

- `scripts/nba_trigger.sql`  
  Triggers include:
  - after inserting a `Game`: auto-insert rows into `participate`
  - after inserting a `Player`: auto-insert a `Stats` row
  - after updating `participate`: update running averages in `Stats`
  - before inserting `Stats`: replace existing stats record for that player

- `scripts/nba_procedure.sql`  
  Stored procedures include:
  - `procedure_update_player_age`
  - `procedure_delete_participate`

- `scripts/nba_queries.sql`  
  Example analytical queries.

- `scripts/nba_insert.sql`  
  Legacy/unused insert script (kept for reference). The notebook loads data via
  CSV instead.

---

## Configuration files: `.env` and `.env.example`

- `.env.example` is a **template** showing which variables are needed.
- `.env` is for **your local machine only** and should **not** be committed, you should take `.env.example`as a reference and rename it to `.env`.

---

## Reset / clean the database

To stop containers:

```bash
docker compose down
```

To stop containers **and delete all database data** (fresh start):

```bash
docker compose down -v
```

Then start again:

```bash
docker compose up -d
```

---

## Troubleshooting

### Port conflict
If port `1521` is already in use on your machine, you must change the host port
mapping in `docker-compose.yml` and update `ORACLE_DSN` accordingly.

---