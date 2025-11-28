#!/bin/bash
echo "Building project using CMake..."

mkdir -p build
cd build

cmake .. -DCMAKE_BUILD_TYPE=Release
cmake --build . --config Release

cd ..

echo "Copying binary to release..."
mkdir -p release
cp build/* release/

echo "Creating release.tar.gz..."
tar -czvf release.tar.gz release/

echo "Done!"
