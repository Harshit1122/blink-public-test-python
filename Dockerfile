FROM python:3.15-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1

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

RUN groupadd --system aidjango \
    && useradd --system --gid aidjango --home-dir /app --shell /usr/sbin/nologin aidjango \
    && chown -R aidjango:aidjango /app

USER aidjango

EXPOSE 5006

CMD ["sh","-c","{ python manage.py collectstatic --noinput || echo \"Static files were not collected\"; } && python manage.py migrate --noinput && exec gunicorn --config gunicorn.conf.py gettingstarted.wsgi"]
