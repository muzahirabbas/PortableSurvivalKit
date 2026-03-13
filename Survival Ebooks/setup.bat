@echo off

echo Downloading file...

curl -L -o archive.zip "https://drive.usercontent.google.com/download?id=1iaSoSZoFx9msNq61vP8qD9E2uyamouC8&export=download&authuser=0&confirm=t&uuid=d78a3be7-45d3-46f8-8194-a1e4068817f0&at=AGN2oQ1q0YhNFkWsTIdwE3V9Y8dC%%3A1773363047233"

echo Extracting...

tar -xf archive.zip

echo Cleaning up...

del archive.zip

echo Done!
pause
