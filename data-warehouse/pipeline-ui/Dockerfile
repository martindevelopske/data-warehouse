FROM node:20-slim AS builder
WORKDIR /app
COPY package*.json ./
RUN npm ci --quiet
COPY . .
RUN npm run build

# Install python3 + dbt-clickhouse so the UI can shell out to dbt and generate.py
FROM node:20-slim
RUN apt-get update -qq && \
    apt-get install -y --no-install-recommends python3 python3-pip python3-venv curl && \
    python3 -m venv /opt/venv && \
    /opt/venv/bin/pip install --quiet dbt-clickhouse pyyaml psycopg2-binary oracledb && \
    apt-get clean && rm -rf /var/lib/apt/lists/*
ENV PATH="/opt/venv/bin:$PATH"

WORKDIR /app
COPY package*.json ./
RUN npm ci --quiet --omit=dev
COPY --from=builder /app/dist ./dist
COPY --from=builder /app/dist-server ./dist-server

ENV NODE_ENV=production
EXPOSE 3000
CMD ["node", "dist-server/index.js"]
