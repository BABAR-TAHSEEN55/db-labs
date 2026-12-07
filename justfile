export DATABASE_URL := env_var_or_default("DATABASE_URL", "postgres://db-labs:db-labs@localhost:5432/db-labs?sslmode=disable")

db-start:
    docker compose -f docker/docker-compose.yaml up -d --wait
db-stop:
    docker compose -f docker/docker-compose.yaml down

db-nuke:
    docker compose -f docker/docker-compose.yaml down -v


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

# the "app" database (users, projects, tasks)
app_url := "postgres://db-labs:db-labs@localhost:5432/app?sslmode=disable"
app_dbmate := "dbmate --url '" + app_url + "' --migrations-dir db/app/migrations --schema-file db/app/schema.sql"

app-new name:
    {{app_dbmate}} new {{name}}

app-up:
    {{app_dbmate}} up

app-rollback:
    {{app_dbmate}} rollback

app-status:
    {{app_dbmate}} status

app-connect:
    docker exec -it db-labs psql -U db-labs -d app
