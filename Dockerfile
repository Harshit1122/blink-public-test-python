FROM python:3.11-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1 \
    PIP_DISABLE_PIP_VERSION_CHECK=1

WORKDIR /app

RUN apt-get update && apt-get install -y --no-install-recommends \
    gcc \
    g++ \
    make \
    python3-dev \
    && rm -rf /var/lib/apt/lists/* /var/lib/dpkg/* /var/cache/* /var/log/*

COPY requirements.txt .
RUN pip install -U pip --no-cache-dir && pip install --no-cache-dir -r requirements.txt

COPY . .

RUN useradd --create-home --shell /bin/bash pytest \
    && chown -R pytest:pytest /app

USER pytest

EXPOSE 5006

CMD ["sh","-c","exec gunicorn --config gunicorn.conf.py gettingstarted.wsgi"]
