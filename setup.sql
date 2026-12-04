-- TimescaleDB Continuous Aggregate demo
-- Run inside psql: docker exec -it timescaledb psql -U postgres

CREATE EXTENSION IF NOT EXISTS timescaledb;
CREATE EXTENSION IF NOT EXISTS timescaledb_toolkit;

-- 1. Hypertable
CREATE TABLE sensor_data (
  time        timestamptz NOT NULL,
  device_id   int,
  temperature double precision
);
SELECT create_hypertable('sensor_data', 'time');

-- 2. Synthetic data: 30 days, 1 reading/minute, 5 devices (~216k rows)
INSERT INTO sensor_data
SELECT t, d, 20 + 5*random() + 3*sin(extract(epoch from t)/3600)
FROM generate_series(now() - interval '30 days', now(), interval '1 minute') t,
     generate_series(1, 5) d;

-- 3. Real-time continuous aggregate (hourly avg/min/max/count)
CREATE MATERIALIZED VIEW sensor_hourly
WITH (timescaledb.continuous,
      timescaledb.materialized_only = false) AS
SELECT
  time_bucket('1 hour', time) AS bucket,
  device_id,
  avg(temperature) AS avg_temp,
  min(temperature) AS min_temp,
  max(temperature) AS max_temp,
  count(*)         AS samples
FROM sensor_data
GROUP BY bucket, device_id
WITH NO DATA;

-- 4. Backfill existing data once
CALL refresh_continuous_aggregate('sensor_hourly', NULL, NULL);

-- 5. Keep it refreshed in the background
SELECT add_continuous_aggregate_policy('sensor_hourly',
  start_offset      => INTERVAL '3 hours',
  end_offset        => INTERVAL '1 hour',
  schedule_interval => INTERVAL '30 minutes');

-- 6. Benchmark: raw table vs CAGG
EXPLAIN ANALYZE
SELECT time_bucket('1 hour', time) AS bucket, avg(temperature)
FROM sensor_data
WHERE device_id = 1 AND time > now() - interval '7 days'
GROUP BY bucket ORDER BY bucket;

EXPLAIN ANALYZE
SELECT bucket, avg_temp
FROM sensor_hourly
WHERE device_id = 1 AND bucket > now() - interval '7 days'
ORDER BY bucket;

-- 7. Rolling 24-hour sample count (window function at query time)
SELECT bucket,
       sum(samples) OVER (ORDER BY bucket ROWS 23 PRECEDING) AS rolling_24h
FROM sensor_hourly
WHERE device_id = 1
ORDER BY bucket DESC
LIMIT 10;

-- 8. Verification queries (for screenshots)
SELECT * FROM timescaledb_information.hypertables;
SELECT * FROM timescaledb_information.continuous_aggregates;
SELECT * FROM timescaledb_information.jobs
WHERE proc_name = 'policy_refresh_continuous_aggregate';
