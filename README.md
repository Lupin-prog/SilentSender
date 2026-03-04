# LocalSend Modded

[![License](https://img.shields.io/badge/license-Apache%202.0-blue.svg)](LICENSE)
[![Platform](https://img.shields.io/badge/platform-Windows-blue)](https://github.com/Lupin-prog/SilentSender/releases)
[![Downloads](https://img.shields.io/github/downloads/Lupin-prog/SilentSender/total)](https://github.com/Lupin-prog/SilentSender/releases)

**SilentSender** – moja zmodyfikowana, szybsza i bardziej prywatna wersja LocalSend.

Wszystkie oryginalne funkcje działają + moje własne dodatki.

### Co dodałem / zmieniłem
 - dodana funkcja silent senda
 - przesyła po cichu pliki za pomocą TCP określone w PATH USER

**Wszystkie oryginalne funkcje LocalSend działają bez zmian.**

### Pobierz (Windows)

**[Pobierz najnowszą wersję z Releases](https://github.com/Lupin-prog/SilentSender/releases)**

Dostępne pliki:
- `SilentSender-Setup.exe` – instalator (zalecany)
- `SilentSender-Portable.zip` – wersja przenośna (bez instalacji)

### Jak zbudować z źródła

```powershell
git clone https://github.com/Lupin-prog/SilentSender.git
cd SilentSender/app

flutter clean
flutter pub get
flutter build windows --release

# WAŻNE – naprawa Release (app.so)
New-Item -ItemType Directory -Force -Path "build\windows\x64\runner\Release\data"
Copy-Item -Path "build\windows\app.so" -Destination "build\windows\x64\runner\Release\data\app.so" -Force

cd build\windows\x64\runner\Release
.\SilentSender.exe