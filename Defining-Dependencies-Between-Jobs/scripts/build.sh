#!/bin/bash
echo "Starting build process..."
echo "Building application: $PROJECT_NAME (version $BUILD_VERSION)"
mkdir -p build
cp src/app.py build/
echo "Build completed successfully! Artifacts placed in build/"
