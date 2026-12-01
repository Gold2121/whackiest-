FROM node:20-bookworm AS frontend
WORKDIR /app/frontend
COPY frontend/package.json .
RUN npm install
COPY frontend/ .
RUN npm run build

FROM python:3.12-slim
WORKDIR /app
COPY pyproject.toml .
COPY core ./core
COPY backend ./backend
COPY whackiest ./whackiest
COPY --from=frontend /app/frontend/dist ./frontend/dist
RUN pip install --no-cache-dir .
ENV PORT=3000
EXPOSE 3000
CMD ["sh", "-c", "uvicorn backend.main:app --host 0.0.0.0 --port ${PORT:-3000}"]
