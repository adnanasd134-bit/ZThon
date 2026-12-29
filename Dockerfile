FROM python:3.11-slim

RUN apt-get update && apt-get install -y \
    git \
    ffmpeg \
    libwebp-dev \
    libjpeg-dev \
    zlib1g-dev \
    gcc \
    imagemagick \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY . .

RUN pip install --no-cache-dir --upgrade pip
RUN pip install --no-cache-dir validators sqlalchemy "psycopg[binary]" psycopg2-binary heroku3 pytz requests psutil aiohttp
RUN pip install --no-cache-dir -r requirements.txt

CMD ["sh", "-c", "PYTHONPATH=/app python3 zira/__main__.py"]
