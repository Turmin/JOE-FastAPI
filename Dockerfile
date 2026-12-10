FROM python:3.14-slim

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY app ./app

RUN useradd --system --no-create-home --uid 10001 appuser
USER appuser

CMD ["uvicorn", "app.joe_api:app", "--host", "0.0.0.0", "--port", "8000", "--workers", "1"]
