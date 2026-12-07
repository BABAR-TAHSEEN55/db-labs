# db-lab

A lab for benchmarking and comparing databases: query performance, throughput, latency, and behavior under load.

## Goals

- Run the same data and workloads across different databases.
- Measure latency (p50/p95/p99), throughput (ops/sec), and resource usage.
- Keep experiments reproducible: pinned versions, containerized setups, seeded data.

## Databases

PostgreSQL, MySQL, SQLite, DuckDB, Redis, MongoDB (to be adjusted).

## Workloads

- Point lookups and range scans
- Joins and aggregations
- Bulk vs. single-row inserts
- Mixed read/write under concurrency
- Indexed vs. unindexed queries

## Layout (planned)

```
docker/      # one compose file per database
datasets/    # data generators
workloads/   # query definitions
bench/       # benchmark runners
results/     # raw output per run
```

## Method

Same hardware and resource limits per database, warm-up before measuring, multiple runs, fixed seeds, and all configs checked in.

## Status

Initial setup. No results yet.
