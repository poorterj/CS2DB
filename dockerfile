# Use Ubuntu 22.04 for high compatibility with C++, Python, and MATLAB
FROM ubuntu:22.04

# Avoid interactive prompts during build
ENV DEBIAN_FRONTEND=noninteractive

# Set the working directory inside the container
WORKDIR /usr/src/app

# ==============================================================================
# 1. SYSTEM, C++, PYTHON, AND DATABASE DEPENDENCIES
# ==============================================================================
RUN apt-get update && apt-get install -y \
    # --- System & Utilities ---
    curl \
    wget \
    git \
    ca-certificates \
    # --- C++ Development Tools ---
    build-essential \
    cmake \
    g++ \
    gdb \
    # --- Python Development Tools ---
    python3 \
    python3-pip \
    python3-dev \
    python3-venv \
    # --- Database Connectors (Postgres/Timescale) ---
    libpq-dev \
    libpqxx-dev \
    # --- Cleanup ---
    && rm -rf /var/lib/apt/lists/*

# ==============================================================================
# 2. PYTHON LIBRARIES (Data Science & DB)
# ==============================================================================
# We install these separately so changes to Python code don't trigger 
# a full system update/reinstall.
RUN pip3 install --no-cache-dir \
    psycopg2-binary \
    sqlalchemy \
    pandas \
    numpy \
    matplotlib

# ==============================================================================
# 3. ENVIRONMENT SETUP
# ==============================================================================
# Ensure Python outputs everything to the terminal immediately
ENV PYTHONUNBUFFERED=1

# (Optional) If you have a requirements.txt, you would add it here:
# COPY requirements.txt .
# RUN pip3 install -r requirements.txt

# The container will stay alive and wait for your commands
CMD ["bash"]