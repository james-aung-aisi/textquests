FROM python:3.12-slim

# Install build tools required by Jericho
# Clean up apt lists in same layer to reduce image size
RUN apt-get update && apt-get install -y \
    gcc \
    make \
    curl \
    git \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Copy requirements and install dependencies
# Install jericho from source (PyPI wheel doesn't include compiled libfrotz.so for all architectures)
COPY requirements.txt .
RUN pip install --no-cache-dir git+https://github.com/microsoft/jericho.git && \
    pip install --no-cache-dir -r requirements.txt

# Copy the rest of the application
COPY . .

# Default command
CMD ["python", "play_textquests.py", "--help"]
