export DATABASE_URL := env_var_or_default("DATABASE_URL", "postgres://db-labs:db-labs@localhost:5432/db-labs?sslmode=disable")

db-start:
    docker compose -f docker/docker-compose.yaml --profile full up -d --wait
db-stop:
    docker compose -f docker/docker-compose.yaml --profile full down

db-nuke:
    docker compose -f docker/docker-compose.yaml --profile full down -v


db-new name:
    dbmate new {{name}}

db-up:
    dbmate up

db-rollback:
    dbmate rollback

db-status:
    dbmate status


db-seed:
    docker exec -i db-labs psql -U db-labs -d db-labs -v ON_ERROR_STOP=1 -1 < db/seed.sql

db-connect:
    docker exec -it db-labs psql -U db-labs -d db-labs

