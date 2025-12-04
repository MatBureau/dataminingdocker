FROM python:3.12-slim

# Set working directory
WORKDIR /workspace

RUN pip install --upgrade pip

# Copy requirements and install dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Install Jupyter Notebook
RUN pip install --no-cache-dir notebook

# Expose Jupyter port
EXPOSE 8888