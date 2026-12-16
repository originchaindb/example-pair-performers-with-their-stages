# Pair performers with their stages

**Festival production** · [Watch the animated Workbench lesson](https://originchaindb.com/university/#3203) · [Market Store](https://originchaindb.com/university/animated/market-store/index.html#pair-performers-with-their-stages)

**Which performances clash?** A festival visitor wants to see every opening song. Two stages can play at once, but one person can't be at both.

Pin each performance to its starting minute. Two pins on the same line mean the openings overlap.

## Get the project

Use Python 3.12. The included sample is fictional. You can start with the offline preview without credentials.

```sh
git clone https://github.com/originchaindb/example-pair-performers-with-their-stages.git
cd example-pair-performers-with-their-stages
python3 -m venv .venv
source .venv/bin/activate
python run.py --check
```

On Windows activate the environment with `.venv\Scripts\Activate.ps1`. The preview uses SQLite in memory. For the actual OriginChainDB exercise, continue below.

## Sample data

The editable input is [sample.json](sample.json). Each row has a unique `id`.

| id | stage | minute |
| --- | --- | --- |
| Jazz | Lawn | 15 |
| Folk | Lawn | 45 |
| Solo | Loft | 15 |

## Connect OriginChainDB

1. Create or choose a **development** database in [OriginChainDB](https://originchaindb.com/). Open **Connect** and copy its complete HTTPS database URL. Use a database access token that can create, insert into and read the sample table. Leave production data out of the exercise.
2. In a Bash or Zsh terminal, install the [Python SDK](https://github.com/originchaindb/originchaindb-python) and set the connection for this session. Paste the token at the hidden prompt. Keep it out of files and source control.

```sh
python -m pip install -r requirements.txt
export OC_URL='https://replace-with-the-database-address-from-Connect'
printf 'Database token > '
read -rs OC_TOKEN
echo
export OC_TOKEN
python run.py --live --load --check
```

3. The first load creates `unishop.slots` and inserts the sample. Rerun with `python run.py --live --check` to read it without loading again. If a load fails partway, inspect that table first and start the exercise in a fresh sandbox. The script never drops an existing table.
4. To follow along in Workbench instead, open SQL and run [workbench.sql](workbench.sql) one statement at a time. Skip CREATE and INSERT if the sample already exists.

## Read the results

### 1. Inspect the data

```sql
SELECT id, stage
FROM unishop.slots
ORDER BY stage, id;
```

Notice Jazz and Folk share a stage. Their stage names alone tell us nothing about timing.

### 2. Answer the question

```sql
SELECT a.id, b.id
FROM unishop.slots a
JOIN unishop.slots b ON a.minute = b.minute
WHERE a.id = 'Jazz'
AND a.id <> b.id;
```

Match equal start times and exclude the starting act itself. Jazz and Solo both start at minute fifteen.

```json
[
  {
    "a.id": "Jazz",
    "b.id": "Solo"
  }
]
```

[expected.json](expected.json) contains both results captured on OriginChainDB. The check compares row values and counts without requiring a particular display order.


## Try a change

Try moving Solo by five minutes. For a full clash detector, include end times too.

Edit a local copy of `sample.json` and run `python run.py`. Leave off `--check` when you change the input. For a new connected run, use a fresh development database. Clear the terminal variables when you finish with `unset OC_TOKEN OC_URL`.
