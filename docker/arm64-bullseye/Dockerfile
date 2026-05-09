# Dockerfile for ARM64 JUCE plugin build
# Base image: Debian Bullseye ARM64
FROM --platform=linux/arm64 debian:bullseye

# Prevent interactive prompts during install
ENV DEBIAN_FRONTEND=noninteractive

# Update package lists and install dependencies
RUN apt-get update && apt-get install -y \
    build-essential \
    ninja-build \
    git \
    pkg-config \
    wget \
    sudo \
    libasound2-dev \
    libjack-jackd2-dev \
    ladspa-sdk \
    libcurl4-openssl-dev \
    libfreetype6-dev \
    libfontconfig1-dev \
    libx11-dev \
    libxcomposite-dev \
    libxcursor-dev \
    libxext-dev \
    libxinerama-dev \
    libxrandr-dev \
    libxrender-dev \
    libglu1-mesa-dev \
    mesa-common-dev \
    && rm -rf /var/lib/apt/lists/*
    

# Download and install latest CMake
RUN wget https://github.com/Kitware/CMake/releases/download/v3.28.0/cmake-3.28.0-linux-aarch64.sh \
    && chmod +x cmake-3.28.0-linux-aarch64.sh \
    && ./cmake-3.28.0-linux-aarch64.sh --skip-license --prefix=/usr/local \
    && rm cmake-3.28.0-linux-aarch64.sh

# Optional: make a non-root user to avoid running everything as root
RUN useradd -ms /bin/bash builder
USER builder

# Set working directory inside container
WORKDIR /project

# Optional: indicate to CMake we are inside Docker
ENV INSIDE_DOCKER=1

# Default command: start a bash shell
CMD ["/bin/bash"]
