FROM python:3.11

# CACHE_BUSTER: 2025-11-12-v2
COPY requirements.txt .
RUN pip install -r requirements.txt

WORKDIR /app
COPY src ./src

ENTRYPOINT [ "python", "-m", "src.main" ]
