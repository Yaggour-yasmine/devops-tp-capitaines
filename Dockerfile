FROM python:3.11-slim AS builder
WORKDIR /build

COPY requirements.txt .

RUN pip install --no-cache-dir --prefix=/install -r requirements.txt

FROM python:3.11-slim
WORKDIR /app

RUN apt-get update && apt-get upgrade -y && rm -rf /var/lib/apt/lists/*

RUN useradd -m appuser

COPY --from=builder /install /usr/local
COPY app.py .

RUN python -m pip install --no-cache-dir --upgrade pip "setuptools>=82.0.0" "wheel>=0.46.2" "jaraco.context>=6.1.0"
RUN python -m pip check && python -m pip uninstall -y pip

USER appuser

EXPOSE 5000

HEALTHCHECK CMD python -c "import urllib.request; urllib.request.urlopen('http://localhost:5000/health')"

CMD ["gunicorn", "-b", "0.0.0.0:5000", "app:app"]