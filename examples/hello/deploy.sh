#!/bin/bash

# Deploy script for helloworld example

TARGET_HOST="root@192.168.42.1"
TARGET_PATH="/root/"

if [ ! -f "./helloworld" ]; then
    echo "Error: helloworld binary not found. Please run build.sh first."
    exit 1
fi

echo "Deploying helloworld to ${TARGET_HOST}..."

scp -O ./helloworld ${TARGET_HOST}:${TARGET_PATH}

if [ $? -eq 0 ]; then
    echo "Deploy successful!"
    echo "To run on the device, use:"
    echo "  ssh ${TARGET_HOST}"
    echo "  cd /root"
    echo "  ./helloworld"
else
    echo "Deploy failed!"
    echo "Make sure you can connect to ${TARGET_HOST}"
    exit 1
fi
