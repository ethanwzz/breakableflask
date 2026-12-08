FROM python:3.13-alpine

RUN apk upgrade --no-cache

WORKDIR /app

RUN adduser -D -u 10001 appuser

COPY requirements.txt .
RUN pip install --no-cache-dir --upgrade pip && \
    pip install --no-cache-dir -r requirements.txt

# setuptools ne sert pas à l'appli : on supprime toutes ses copies
RUN pip uninstall -y setuptools wheel || true; \
    find / -xdev -depth -name "setuptools*" -exec rm -rf {} \; || true

COPY --chown=appuser:appuser main.py .

USER appuser
EXPOSE 4000
CMD ["python", "main.py"]
