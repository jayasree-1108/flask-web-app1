FROM python:3.14.0a2-slim

WORKDIR /flaskapp

COPY app.py requirements.txt /flaskapp/

RUN pip install --no-cache-dir -r requirements.txt

RUN useradd -m appuser && chown -R appuser:appuser /flaskapp
USER appuser

CMD ["python", "app.py"]
