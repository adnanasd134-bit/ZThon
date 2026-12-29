FROM python:3.11-slim

RUN apt-get update && apt-get install -y \
    git \
    ffmpeg \
    libwebp-dev \
    libjpeg-dev \
    zlib1g-dev \
    gcc \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /root/zira
COPY . .

RUN pip install --no-cache-dir --upgrade pip
RUN pip install --no-cache-dir validators
RUN pip install --no-cache-dir -r requirements.txt

CMD ["python3", "-m", "zira"]
