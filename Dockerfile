FROM python:3.15
ENV PYTHONUNBUFFERED=1
WORKDIR /app
COPY requirements.txt ./
RUN pip install --no-cache-dir -r requirements.txt
COPY . .
RUN useradd --create-home app && find /app -path "*/node_modules" -prune -o -exec chown -h app:app {} +
USER app
EXPOSE 5006
CMD ["sh","-c","{ python manage.py collectstatic --noinput || echo \"Static files were not collected\"; } && python manage.py migrate --noinput && exec gunicorn --config gunicorn.conf.py gettingstarted.wsgi"]
