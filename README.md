# Maliasili Superset

## Start the stack

```bash
cd /opt/faru-gateway/faru-superset
sudo docker compose up -d --build --force-recreate
```

Superset will be available at `http://localhost:8088`.

## Login

- Username: ``
- Password: ``

## Connect Superset to MongoDB (best practice)

Superset connects to MongoDB through Trino (SQL layer).

1. In Superset, go to **Settings → Database Connections → + Database**.
2. Choose **Trino**.
3. Use this SQLAlchemy URI:

```
trino://trino@host.docker.internal:8080/mongodb/faru-mnrt
```
sudo docker compose up -d --build --force-recreate


4. Click **Test Connection**, then **Save**.

### If MongoDB requires authentication

Update `trino/catalog/mongodb.properties` with credentials, for example:

```
mongodb.connection-url=mongodb://<user>:<pass>@host.docker.internal:27017/?authSource=admin
```

Then restart the stack:

```bash
sudo docker compose up -d --build --force-recreate
```
