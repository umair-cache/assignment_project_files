@echo off
echo Building project using CMake...

REM Create build directory
if not exist build mkdir build
cd build

REM Configure and build (Release mode)
cmake .. -DCMAKE_BUILD_TYPE=Release
cmake --build . --config Release

cd ..

echo Copying binary to release/...
if not exist release mkdir release

REM Copy exe file (wildcard covers any exe created)
copy build\*.exe release\

echo Creating release.zip...
powershell Compress-Archive -Path release\* -DestinationPath release.zip -Force

echo Done!
