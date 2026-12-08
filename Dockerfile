# Ultra-lean Multi-stage Dockerfile for 100% Free Cloud Hosting (Render.com Free 512MB / Koyeb / Railway / VPS)
# Stage 1: Build React + Vite + Tailwind PWA frontend
FROM node:22-alpine AS frontend-build
WORKDIR /app/frontend
COPY frontend/package.json frontend/package-lock.json* ./
RUN npm ci --no-audit --no-fund || npm install --no-audit --no-fund
COPY frontend/ ./
RUN npm run build

# Stage 2: Ultra-lightweight Python 3.12 + FastAPI (~65MB RAM) connected to Cloudflare R2 (5.29GB past papers)
FROM python:3.12-slim
WORKDIR /app

COPY backend/requirements-lite.txt ./backend/requirements-lite.txt
RUN pip install --no-cache-dir -r backend/requirements-lite.txt

COPY backend/ ./backend/
COPY --from=frontend-build /app/frontend/dist ./frontend/dist

RUN mkdir -p /app/data/uploads /app/data/trimmed_cache /app/data/raw_backup /app/past_papers \
    && chmod -R 777 /app/data /app/past_papers

ENV CLOUD_MODE=true \
    BACKEND_HOST=0.0.0.0 \
    PORT=10000 \
    PYTHONUTF8=1

EXPOSE 10000

CMD ["sh", "-c", "python -m uvicorn backend.main:app --host 0.0.0.0 --port ${PORT:-10000}"]
