#!/bin/bash

# Run script for helloworld example

TARGET_HOST="root@192.168.42.1"
TARGET_PATH="/root/helloworld"

echo "Connecting to ${TARGET_HOST}..."
echo "Running helloworld on device..."
echo ""

ssh ${TARGET_HOST} ${TARGET_PATH}

if [ $? -eq 0 ]; then
    echo ""
    echo "Execution completed successfully!"
else
    echo ""
    echo "Execution failed!"
    echo "Make sure the binary is deployed to ${TARGET_PATH}"
    exit 1
fi
