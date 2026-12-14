FROM python:3.12-slim

# Set working directory
WORKDIR /app

# Upgrade pip
RUN python -m pip install --upgrade pip setuptools wheel

# Install dependencies
COPY requirements.txt .
COPY /templates/index.html .
COPY /templates/page2.html .

RUN python -m pip install --no-cache-dir -r requirements.txt

# Copy application files
COPY PythonAPI.py .

# Expose the service port
EXPOSE 8000

# Run the Python API
CMD ["python", "PythonAPI.py"]
