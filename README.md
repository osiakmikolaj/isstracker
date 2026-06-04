# ISS Tracker

Projekt aplikacji mobilnej stworzonej we frameworku Flutter, służącej do śledzenia Międzynarodowej Stacji Kosmicznej (ISS) na żywo.

## Funkcje aplikacji

Aplikacja składa się z kilku głównych ekranów:
- **Ekran Mapy (`map_screen`)** - Wyświetla aktualną pozycję ISS na mapie.
- **Ekran Załogi (`crew_screen`)** - Prezentuje informacje o astronautach aktualnie przebywających na pokładzie stacji.
- **Ekran Telemetrii (`telemetry_screen`)** - Pokazuje dane telemetryczne stacji (np. prędkość, wysokość).
- **Ekran Powitalny (`splash_screen`)** - Ekran ładowania uruchamiany przy starcie aplikacji.

## Uruchomienie projektu

1. Upewnij się, że masz zainstalowane środowisko [Flutter](https://docs.flutter.dev/get-started/install).
2. Sklonuj repozytorium:
   ```bash
   git clone git@github.com:osiakmikolaj/isstracker.git
   ```
3. Pobierz zależności:
   ```bash
   flutter pub get
   ```
4. Uruchom aplikację na wybranym emulatorze lub urządzeniu fizycznym:
   ```bash
   flutter run
   ```

## Struktura katalogów

Główny kod aplikacji znajduje się w folderze `lib/`:
- `main.dart` - główny punkt wejścia do aplikacji.
- `navigation.dart` - plik odpowiedzialny za dolny pasek nawigacji i przełączanie zakładek.
- `screens/` - katalog zawierający wszystkie widoki aplikacji.

