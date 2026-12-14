FROM python:3.11-slim

WORKDIR /app

# Install unzip
RUN apt-get update && apt-get install -y unzip && rm -rf /var/lib/apt/lists/*

# Copy the zip from your repo into the image
COPY eagle.zip .

# Unzip it and clean up
RUN unzip eagle.zip -d . && rm eagle.zip

# Install dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Render sets PORT env var; your Flask app already reads it
EXPOSE 10000

CMD ["python", "bot.py"]
