@echo off
if not exist out mkdir out
javac --release 17 -cp "lib/*" -d out src\expenser\*.java
if errorlevel 1 (
  echo Build failed.
) else (
  echo Build OK.
)
