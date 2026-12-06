# Modo desarrollo

`dev.sh` ejecuta Quickshell directamente sobre `qml/`, sin instalar ni tocar el sistema. Quickshell recarga los QML al guardar.

| Comando | Qué hace |
|---|---|
| `./dev.sh` o `./dev.sh settings` | Abre los ajustes |
| `./dev.sh preview` | Abre el greeter en ventana de prueba (contraseña `ooze`) |
| `./dev.sh both` | Ajustes y vista previa a la vez |
| `./dev.sh toggle` | Abre o cierra los ajustes (útil para un atajo mientras desarrollas) |
| `./dev.sh wall imagen.png` | Copia una imagen a los fondos de desarrollo |
| `./dev.sh clean` | Borra los datos de desarrollo |

## Cómo funciona

- Si `quickshell` no está en el `PATH`, el script entra solo a `nix develop` del flake (quickshell, python, procps y la fuente de símbolos).
- Configuración, caché y fondos viven en `.dev/` (ignorado por git). Se pueden cambiar con `OOZELOGIN_DEV_DIR`, `OOZELOGIN_DIR` y `OOZELOGIN_CACHE`.
- Valores por defecto de la interfaz para pruebas: archivo `.dev.settings.json` en la raíz, con el mismo formato que `services.oozelogin.settings`.
- Variables opcionales: `OOZELOGIN_SESSIONS`, `OOZELOGIN_LAYOUTS` (por defecto `us,latam`) y `OOZELOGIN_COMPOSITOR`.
- El botón **Probar** de los ajustes abre la vista previa con los mismos datos de desarrollo.
- `oozelogin-sync` se ejecuta desde `tools/` y escribe en `.dev/`.
