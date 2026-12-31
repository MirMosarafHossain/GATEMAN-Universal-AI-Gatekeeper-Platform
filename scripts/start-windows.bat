@echo off
where node >nul 2>nul || (echo Node.js 20+ is required. Install it from https://nodejs.org/ & exit /b 1)
node --version
npm start
