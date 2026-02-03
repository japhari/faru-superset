FROM apache/superset:latest

USER root
RUN apt-get update \
  && apt-get install -y --no-install-recommends g++ python3-venv \
  && rm -rf /var/lib/apt/lists/*

ENV PATH="/app/.venv/bin:$PATH"
RUN python -m venv /app/.venv

COPY requirements.txt /app/requirements.txt
RUN /app/.venv/bin/pip install --no-cache-dir -r /app/requirements.txt
RUN /app/.venv/bin/pip install --no-cache-dir trino sqlalchemy-trino
USER superset
