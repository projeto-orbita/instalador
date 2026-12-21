@echo off
title Projeto Orbita - Instalacao
powershell -NoProfile -ExecutionPolicy Bypass -Command "irm https://raw.githubusercontent.com/projeto-orbita/instalador/main/instalar.ps1 | iex"
pause
