FROM python:3.8-slim

WORKDIR /app
COPY . /app

# Install dependencies
RUN pip install --no-cache-dir Flask gunicorn

# Set environment variable (optional)
ENV NAME Mark

# Use Gunicorn for production
CMD ["gunicorn", "-b", "0.0.0.0:8080", "app:app"]
