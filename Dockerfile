FROM python:3.12-slim

# Set working directory
WORKDIR /app

# Copy application files
COPY PythonAPI.py .

# Expose the service port
EXPOSE 8000

# Run the Python API
CMD ["python", "PythonAPI.py"]
