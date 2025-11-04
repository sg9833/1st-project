#!/bin/bash

# Finance Tracker - Quick Start Script for Mac/Linux
# This script helps you quickly start the Finance Tracker application

echo "=========================================="
echo "Finance Tracker - Quick Start"
echo "=========================================="
echo ""

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check if Java is installed and set to Java 21
echo "Checking prerequisites..."
if ! command -v java &> /dev/null; then
    echo -e "${RED}❌ Java is not installed!${NC}"
    echo "Please install Java 17 or higher from: https://adoptium.net/"
    exit 1
fi

# Try to use Java 21 if available, otherwise use default Java
if /usr/libexec/java_home -v 21 &> /dev/null; then
    export JAVA_HOME=$(/usr/libexec/java_home -v 21)
    echo -e "${GREEN}✓ Using Java 21 (recommended)${NC}"
elif /usr/libexec/java_home -v 17 &> /dev/null; then
    export JAVA_HOME=$(/usr/libexec/java_home -v 17)
    echo -e "${GREEN}✓ Using Java 17${NC}"
else
    JAVA_VERSION=$(java -version 2>&1 | awk -F '"' '/version/ {print $2}' | cut -d'.' -f1)
    echo -e "${YELLOW}⚠ Using default Java $JAVA_VERSION (Java 17 or 21 recommended)${NC}"
fi

# Check if MySQL is running
echo "Checking MySQL..."
if ! command -v mysql &> /dev/null; then
    echo -e "${YELLOW}⚠ MySQL command not found. Make sure MySQL is installed and running.${NC}"
else
    if pgrep -x "mysqld" > /dev/null; then
        echo -e "${GREEN}✓ MySQL is running${NC}"
    else
        echo -e "${YELLOW}⚠ MySQL is not running. Starting MySQL...${NC}"
        # Try to start MySQL (works on Mac with Homebrew)
        if command -v mysql.server &> /dev/null; then
            mysql.server start
        else
            echo -e "${RED}❌ Could not start MySQL automatically. Please start it manually.${NC}"
            exit 1
        fi
    fi
fi

echo ""
echo "Building application..."
echo "This may take a few minutes on first run..."
echo ""

# Build the application
if [ -f "./mvnw" ]; then
    chmod +x ./mvnw
    ./mvnw clean package -DskipTests
else
    mvn clean package -DskipTests
fi

if [ $? -ne 0 ]; then
    echo -e "${RED}❌ Build failed!${NC}"
    echo "Please check the error messages above."
    exit 1
fi

echo ""
echo -e "${GREEN}✓ Build successful!${NC}"
echo ""
echo "Starting Finance Tracker application..."
echo ""
echo "=========================================="
echo "Application will be available at:"
echo -e "${GREEN}http://localhost:8080${NC}"
echo "=========================================="
echo ""
echo "Press Ctrl+C to stop the application"
echo ""

# Run the application
if [ -f "./mvnw" ]; then
    ./mvnw spring-boot:run
else
    mvn spring-boot:run
fi
