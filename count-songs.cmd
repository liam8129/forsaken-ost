@echo off
findstr /b "https://" "%~dp0Forsaken OST (Roblox).txt" | findstr /v /c:"Next Themes:" | find /c /v ""
