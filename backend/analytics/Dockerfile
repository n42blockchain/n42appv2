FROM python:3.13-slim@sha256:8ecf205d1da0963036b80808e1d91b2a92c6eb305ecf9e663b5b4934e33d0f1f
ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1 N42_COLLECTOR_DB=/data/reports.sqlite3
RUN pip install --no-cache-dir --disable-pip-version-check gunicorn==27.0.1 \
    && install -d -o 65532 -g 65532 -m 0700 /data
WORKDIR /app
COPY docs/plans/analytics/events.csv docs/plans/analytics/
COPY backend/analytics/ backend/analytics/
USER 65532:65532
CMD ["gunicorn","--no-control-socket","--bind","0.0.0.0:8743","--workers","2","--timeout","15","backend.analytics.collector:create_app()"]
