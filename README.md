# TimescaleDB Continuous Aggregate Demo

Built for the MLH Open Source Week challenge. This project creates a **real-time Continuous Aggregate (CAGG)** on a TimescaleDB hypertable to pre-compute hourly metrics (average, min, max, sample count) so dashboard queries stay fast.

## What's inside

| File | Purpose |
|---|---|
| `setup.sql` | Full setup: hypertable, sample data, CAGG, refresh policy, benchmarks |
| `screenshots/` | Terminal captures of the results |

## Schema

`sensor_data` is a hypertable partitioned on `time`:

| Column | Type |
|---|---|
| time | timestamptz |
| device_id | int |
| temperature | double precision |

Sample data: 30 days of 1-minute readings across 5 devices (216,005 rows).

## The continuous aggregate

`sensor_hourly` buckets readings per hour and device using `time_bucket('1 hour', time)`, storing `avg_temp`, `min_temp`, `max_temp`, and `samples`.

- `materialized_only = false` makes it **real-time**: queries combine pre-computed buckets with the newest raw rows.
- A refresh policy (every 30 minutes, 3-hour start offset, 1-hour end offset) keeps it updated in the background.

## Results

Query: hourly average temperature for one device over the last 7 days.

| Query | Execution time |
|---|---|
| Raw `sensor_data` | 11.621 ms |
| CAGG `sensor_hourly` | 0.267 ms |

That is roughly **43x faster**. The raw query scanned about 10,000 rows and filtered out about 40,000 more, while the CAGG read about 168 pre-computed rows. The gap widens as the raw table grows, since the CAGG cost stays nearly flat.

## Rolling totals

Window functions can't live inside a CAGG, so the hourly sums are stored in the CAGG and the rolling 24-hour total is computed at query time (see section 7 of `setup.sql`).

## Run it yourself

1. Start TimescaleDB:
   ```
   docker run -d --name timescaledb -p 5432:5432 -e POSTGRES_PASSWORD=password timescale/timescaledb-ha:pg17
   ```
2. Open psql:
   ```
   docker exec -it timescaledb psql -U postgres
   ```
3. Run the contents of `setup.sql` (or from PowerShell: `Get-Content setup.sql | docker exec -i timescaledb psql -U postgres`).

## Screenshots

![Query plans](screenshots/explain-analyze.png)
![CAGG output](screenshots/cagg-output.png)

## Tech

TimescaleDB (PostgreSQL 17), Docker, SQL.
