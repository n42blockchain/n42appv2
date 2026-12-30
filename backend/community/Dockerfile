FROM python:3.13-slim@sha256:8ecf205d1da0963036b80808e1d91b2a92c6eb305ecf9e663b5b4934e33d0f1f
RUN pip install --no-cache-dir --disable-pip-version-check gunicorn==27.0.1 && install -d -o 65532 -g 65532 -m 0700 /data
WORKDIR /app
COPY points.py .
USER 65532:65532
CMD ["gunicorn","--no-control-socket","--bind","0.0.0.0:8080","--threads","4","points:create_app()"]
