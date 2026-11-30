#!/usr/bin/env sh
# scope-guard.sh — PreToolUse hook dla trybu frontend-developer (polityka P1)
#
# Przechwytuje próby zapisu (write_file, apply_diff, search_and_replace,
# insert_content) do plików poza booking_system_frontend/ i blokuje je
# z komunikatem wskazującym właściciela obszaru oraz propozycją eskalacji.
#
# Wywoływany przez Bob IDE jako PreToolUse tylko gdy aktywny jest tryb
# frontend-developer (matcher: write_file|apply_diff|search_and_replace|insert_content).
# Poza tym trybem hook jest zarejestrowany, ale matcher nie zadziała.
#
# Protokół Bob hooks:
#   exit 0  → operacja dozwolona, kontynuuj
#   exit 2  → operacja ZABLOKOWANA; Bob wyświetla stdout jako komunikat

set -eu

# Odczytaj nazwę narzędzia i ścieżkę pliku z payload JSON (env var HOOK_TOOL_INPUT)
TOOL_NAME="${HOOK_TOOL_NAME:-}"
TOOL_INPUT="${HOOK_TOOL_INPUT:-}"

# Wyciągnij ścieżkę pliku z JSON payload (pole "path")
FILE_PATH=""
if [ -n "$TOOL_INPUT" ]; then
  FILE_PATH=$(printf '%s' "$TOOL_INPUT" | grep -o '"path"[[:space:]]*:[[:space:]]*"[^"]*"' | head -1 | sed 's/.*"path"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/')
fi

# Jeśli brak ścieżki lub narzędzie nie jest narzędziem zapisu — przepuść
case "$TOOL_NAME" in
  write_file|apply_diff|search_and_replace|insert_content) ;;
  *) exit 0 ;;
esac

[ -z "$FILE_PATH" ] && exit 0

# Normalizuj separatory (Windows backslash → forward slash)
NORMALIZED=$(printf '%s' "$FILE_PATH" | tr '\\' '/')

# Sprawdź czy ścieżka jest w dozwolonym obszarze frontendu
case "$NORMALIZED" in
  */booking_system_frontend/*|booking_system_frontend/*)
    # Dozwolony obszar — przepuść
    exit 0
    ;;
esac

# --- BLOKADA ---
# Ustal właściciela obszaru na podstawie ścieżki
OWNER="backend developer"
case "$NORMALIZED" in
  */booking_system_inventory_hold_service/*|booking_system_inventory_hold_service/*)
    OWNER="backend developer (Java hold service)"
    ;;
  */.github/*|.github/*|*/scripts/*|scripts/*)
    OWNER="DevOps / administrator"
    ;;
  */booking_system_backend/*|booking_system_backend/*)
    OWNER="backend developer (Python/FastAPI)"
    ;;
esac

cat <<MSG
[P1 · Zakres pracy frontendu] Odmowa zapisu.

Plik: $FILE_PATH
Właściciel obszaru: $OWNER

Ten plik leży poza zakresem pracy frontend developera.
Zmiana wymaga dostępu do obszaru: $OWNER.

Mogę przygotować zadanie dla $OWNER z opisem potrzebnej zmiany.
Czy mam to zrobić?
MSG

exit 2
