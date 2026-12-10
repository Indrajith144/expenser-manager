@echo off
echo Starting the dashboard at http://localhost:8765
echo Keep this window open. Press Ctrl+C or close it to stop.
start "" cmd /c "timeout /t 2 >nul & start http://localhost:8765"
java --enable-native-access=ALL-UNNAMED -cp "out;lib/*" expenser.WebServer
pause
