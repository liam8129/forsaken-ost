@echo off
findstr /b /l /c:"* [" "%~dp0..\Forsaken OST (Roblox).md" | findstr /v /l /c:"Next Themes:" | find /c /v ""
