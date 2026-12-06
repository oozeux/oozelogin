#!/usr/bin/env bash
set -eu

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEV="${OOZELOGIN_DEV_DIR:-$ROOT/.dev}"

say() { printf '\033[1;35m==>\033[0m %s\n' "$*"; }
die() { printf '\033[1;31merror:\033[0m %s\n' "$*" >&2; exit 1; }

usage() {
  cat <<USAGE
Uso: ./dev.sh [comando]

  settings   Abre la ventana de ajustes (por defecto)
  preview    Abre el greeter en una ventana de prueba (contraseña: ooze)
  both       Abre ajustes y vista previa a la vez
  toggle     Abre los ajustes si están cerrados y los cierra si están abiertos
  wall FILE  Copia una imagen a los fondos de desarrollo
  clean      Borra la configuración de desarrollo ($DEV)
  help       Muestra esta ayuda

Quickshell recarga los QML al guardar, no hace falta reiniciar.
Los datos de desarrollo viven en $DEV y no tocan el sistema.
USAGE
}

enter_nix() {
  [ -z "${OOZELOGIN_DEV_SHELL:-}" ] || die "quickshell no está disponible ni dentro de nix develop"
  command -v nix >/dev/null 2>&1 || die "Falta quickshell y nix. Instala uno de los dos"
  say "Entrando al devShell del flake"
  exec nix develop "path:$ROOT" --command env OOZELOGIN_DEV_SHELL=1 "$ROOT/dev.sh" "$@"
}

setup_fonts() {
  [ -n "${OOZELOGIN_DEV_FONTS:-}" ] || return 0
  mkdir -p "$DEV"
  cat > "$DEV/fonts.conf" <<FONTS
<?xml version="1.0"?>
<!DOCTYPE fontconfig SYSTEM "fonts.dtd">
<fontconfig>
  <include ignore_missing="yes">/etc/fonts/fonts.conf</include>
  <dir>$OOZELOGIN_DEV_FONTS</dir>
  <cachedir>$DEV/fontcache</cachedir>
</fontconfig>
FONTS
  export FONTCONFIG_FILE="$DEV/fonts.conf"
}

setup_env() {
  mkdir -p "$DEV/state/wallpapers" "$DEV/cache"
  export OOZELOGIN_DIR="${OOZELOGIN_DIR:-$DEV/state}"
  export OOZELOGIN_CACHE="${OOZELOGIN_CACHE:-$DEV/cache}"
  export OOZELOGIN_QS="$(command -v quickshell)"
  export OOZELOGIN_SYNC="$ROOT/tools/oozelogin-sync"
  export OOZELOGIN_COMPOSITOR="${OOZELOGIN_COMPOSITOR:-hyprland}"
  export OOZELOGIN_LAYOUTS="${OOZELOGIN_LAYOUTS:-us,latam}"
  if [ -z "${OOZELOGIN_SESSIONS:-}" ]; then
    for d in /run/current-system/sw/share/wayland-sessions /usr/share/wayland-sessions; do
      [ -d "$d" ] && { OOZELOGIN_SESSIONS="$d"; break; }
    done
    export OOZELOGIN_SESSIONS="${OOZELOGIN_SESSIONS:-/usr/share/wayland-sessions}"
  fi
  if [ -f "$ROOT/.dev.settings.json" ]; then export OOZELOGIN_BASE="$ROOT/.dev.settings.json"; fi
  setup_fonts
}

run_settings() { exec quickshell -p "$ROOT/qml/settings.qml"; }

run_preview() { OOZELOGIN_PREVIEW=1 exec quickshell -p "$ROOT/qml/shell.qml"; }

cmd="${1:-settings}"
case "$cmd" in
  help|-h|--help) usage; exit 0 ;;
  clean) rm -rf "$DEV"; say "Datos de desarrollo eliminados"; exit 0 ;;
esac

command -v quickshell >/dev/null 2>&1 || enter_nix "$@"
setup_env

case "$cmd" in
  settings) say "Ajustes desde $ROOT/qml"; run_settings ;;
  preview) say "Vista previa desde $ROOT/qml"; run_preview ;;
  both)
    say "Ajustes y vista previa desde $ROOT/qml"
    (OOZELOGIN_PREVIEW=1 quickshell -p "$ROOT/qml/shell.qml" &)
    run_settings
    ;;
  toggle)
    export OOZELOGIN_SETTINGS_QML="$ROOT/qml/settings.qml"
    export OOZELOGIN_SETTINGS_CMD="$ROOT/dev.sh"
    exec "$ROOT/tools/oozelogin-settings-toggle"
    ;;
  wall)
    [ -f "${2:-}" ] || die "Uso: ./dev.sh wall /ruta/imagen.png"
    cp -- "$2" "$OOZELOGIN_DIR/wallpapers/"
    say "Imagen copiada a $OOZELOGIN_DIR/wallpapers"
    ;;
  *) usage; exit 1 ;;
esac
