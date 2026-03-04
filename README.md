# LocalSend Modded

[![License](https://img.shields.io/badge/license-Apache%202.0-blue.svg)](LICENSE)
[![Platform](https://img.shields.io/badge/platform-Windows-blue)](https://github.com/TWOJA_NAZWA/localsend-modded/releases)

**Moja zmodyfikowana wersja LocalSend** – szybki, bezpieczny i darmowy transfer plików między urządzeniami.

### Co dodałem / zmieniłem
 - dodana funkcja silent senda
 - przesyła po cichu pliki za pomocą TCP określone w PATH USER

**Wszystkie oryginalne funkcje LocalSend działają bez zmian.**

### Pobierz (Windows)

→ **[Pobierz najnowszą wersję](https://github.com/Lupin-prog/SilentSender.git)**

Dostępne formaty:
- `LocalSend-Modded-Setup.exe` – instalator (zalecany)
- `LocalSend-Modded-Portable.zip` – wersja przenośna (bez instalacji)

### Jak zbudować samodzielnie

```powershell
git clone https://github.com/Lupin-prog/SilentSender.git

flutter clean
flutter pub get
flutter build windows --release

# WAŻNE – naprawa Release (app.so)
New-Item -ItemType Directory -Force -Path "build\windows\x64\runner\Release\data"
Copy-Item -Path "build\windows\app.so" -Destination "build\windows\x64\runner\Release\data\app.so" -Force