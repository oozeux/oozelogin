# OozeLogin: estilos de pantalla

Este documento explica cómo está organizada la pantalla de inicio de sesión, qué hace cada bloque y cómo añadir un estilo nuevo. El código QML no lleva comentarios; la explicación vive aquí.

## Estilos disponibles

| Valor de `layoutStyle` | Nombre | Descripción |
|---|---|---|
| `single` (por defecto) | Tarjeta única | Una tarjeta de cristal centrada. El avatar sobresale por arriba. Contiene nombre, reloj, contraseña, estado y controles. |
| `split` | Dashboard | Reloj a la izquierda, divisor vertical, tarjeta de acceso y panel lateral con sesión, teclado, reiniciar y apagar. |
| `ambient` | Minimalista | Sin tarjeta. Reloj grande, avatar, nombre y contraseña sobre el fondo. Luna, reiniciar y apagar arriba a la derecha; sesión y teclado abajo a la derecha. |
| `classic` | Clásico | El diseño anterior: panel de información a la izquierda, panel de sesión a la derecha y acceso al centro. |
| `aurora` | Aurora Glass | Fondo con luces de aurora y partículas, reloj en tarjeta de cristal arriba a la izquierda, energía arriba a la derecha, avatar con anillo giratorio, saludo entre líneas, nombre, campo de cristal y debajo sesión y teclado, todo sobre olas de varias capas. |

Se cambia desde **Ajustes > Interfaz > Estilo de pantalla** o con `layoutStyle = "split"` en la configuración declarativa (ver abajo). Un valor desconocido cae a `single`.

## Estructura de carpetas

```
qml/
  shell.qml            Ventanas del greeter (una por pantalla) y ventana de vista previa
  settings.qml         Ventana de ajustes
  Core/                Estado compartido (singletons)
  Layouts/             Un archivo por estilo de pantalla
  Ui/                  Componentes reutilizables
  Settings/            Páginas y controles de la ventana de ajustes
```

## Core (singletons)

| Archivo | Responsabilidad |
|---|---|
| `Config.qml` | Lee y guarda la configuración. Valores por defecto en `defaults`. `Config.v` es la configuración final. |
| `Auth.qml` | Conversación con greetd. Expone `username`, `shownName`, `avatarSource`, `sessionId`, estado de error y `submit()`. |
| `Sys.qml` | Usuarios, sesiones, distribución de teclado (`setLayout`, `cycleLayout`), batería y acciones de energía (`reboot`, `poweroff`, `suspend`). |
| `Strings.qml` | Textos en español e inglés, fechas, hora y los 20 mensajes por idioma (`messages`: `any`, `morning`, `afternoon`, `night`). `message(hour, seed)` elige uno. |
| `Glyph.qml` | Códigos de iconos Nerd Font. |

## Escena y contrato de los layouts

`Ui/Scene.qml` dibuja el fondo (`Backdrop`), captura clics en espacio vacío y carga con un `Loader` el layout elegido.

Todo archivo de `Layouts/` debe ofrecer esta interfaz:

| Miembro | Tipo | Uso |
|---|---|---|
| `u` | `real` | Factor de escala. Todas las medidas se multiplican por él. |
| `backdrop` | `Item` | Fondo que `Glass` usa para el desenfoque. |
| `menu` | `string` | Menú desplegable abierto (`""`, `"session"` o `"language"`). |
| `focusInput()` | función | Devuelve el foco al campo de contraseña. |
| `dismiss()` | función | Cierra menús abiertos. La escena lo llama al hacer clic fuera. |

### Reglas importantes

- Un `Glass` debe ser hijo directo del layout. Calcula la zona de fondo a desenfocar con su `x` e `y`, que deben estar en el mismo sistema de coordenadas que el fondo.
- El contenido de un `Glass` se coloca dentro de él (por ejemplo con un `ColumnLayout`).
- Para que un menú abierto quede por encima, el contenedor correspondiente sube su `z` a 100 mientras `menu !== ""`. El avatar de `SingleCardLayout` usa `card.z + 1` para no quedar tapado.

## Qué contiene cada layout

**SingleCardLayout**: barra superior plana, tarjeta `Glass` (nombre, `ClockBlock`, `PasswordField`, `StatusLine`, `ControlBar`, `UserChips`), `AvatarHalo` montado sobre el borde superior, barra de controles opcional debajo, frase inferior y puntos de fondo. Opción `singleToolbar`: `inside` (dentro de la tarjeta) o `below` (en una pastilla debajo).

**SplitLayout**: `ClockBlock`, divisor degradado, tarjeta de acceso y panel lateral con `SessionDrop`, `LanguageDrop` y dos `PowerButton` en modo fila. El conjunto se centra y se ajusta si falta el reloj o el panel.

**AmbientLayout**: `ClockBlock` con sombra, avatar, nombre en `Pill`, campo de contraseña, estado, tres `PowerButton` circulares arriba a la derecha y un `ControlBar` sin energía abajo a la derecha.

**AuroraLayout**: `AuroraLights` y `AuroraWaves` de fondo, `TopBar` plana, `AuroraClock` dentro de una tarjeta `Glass` arriba a la izquierda y tres `PowerButton` arriba a la derecha. En el centro, de arriba abajo: `AuroraAvatar`, saludo (`Strings.greeting`) entre dos líneas, nombre, campo de contraseña dentro de un `Glass` con borde de acento, `StatusLine`, `ControlBar` (sesión y teclado, menús hacia abajo) y `UserChips`. Abajo: `Tagline`, marca inferior y `Dots`. El bloque central se centra en vertical, algo por debajo del medio, y nunca invade las olas. Las posiciones se calculan a mano porque el `Glass` debe ser hijo directo del layout.

**ClassicLayout**: el `Scene` anterior movido tal cual: `TopBar`, `InfoPanel`, `SidePanel`, `AuthBlock`, `Tagline`, marca inferior y `Dots`.

## Componentes de Ui añadidos

| Componente | Función |
|---|---|
| `ClockBlock` | Hora y fecha. Propiedades `timeSize`, `dateSize`, `shadow`. |
| `PasswordField` | Campo de contraseña con sacudida de error, ojo y aviso de bloqueo de mayúsculas. |
| `StatusLine` | Mensaje de estado, error o vista previa. |
| `UserChips` | Lista de usuarios cuando hay más de uno. |
| `AvatarHalo` | Avatar con anillo exterior. |
| `DropPill` | Pastilla desplegable genérica. `up` abre hacia arriba, `block` ocupa todo el ancho, `popupAlign` alinea el menú. |
| `SessionDrop` | Selector de sesión. |
| `LanguageDrop` | Selector de teclado e idioma de la interfaz. |
| `PowerButton` | Reiniciar, apagar o suspender. Pide confirmación con un segundo clic en 3 segundos. En vista previa no ejecuta nada. |
| `ControlBar` | Fila con sesión, teclado y botones de energía. |
| `AuroraLights` | Tres luces de gradiente radial que derivan lentamente y partículas ascendentes. Los tonos salen del color de acento. |
| `AuroraAvatar` | Avatar con resplandor, anillo de gradiente cónico giratorio y aro exterior. |
| `AuroraClock` | Hora grande y fecha con icono. Va dentro de un `Glass`. |
| `AuroraWaves` | Cuatro olas grandes de seno suave con relleno degradado, línea de degradado violeta a azul derivado del acento y halo. Cada capa tiene su periodo, amplitud y velocidad y se desplazan en direcciones opuestas. |
| `ShadowFx` | Sombra suave reutilizable para textos. |

`AuthBlock`, `TopBar` y `Scene` se modificaron: `AuthBlock` ahora usa `PasswordField`, `StatusLine` y `UserChips`; `TopBar` acepta `flat` y `showRight`.

## Qué opción afecta a qué estilo

| Opción | Estilos |
|---|---|
| `rotatingMessages` | Todos (frase inferior). Activo por defecto: usa los mensajes de `Strings.messages` según idioma y hora |
| `showTopBar`, `showTagline`, `showDots`, `showUsers`, `labelBubbles` | Todos |
| `showClock`, `clock24h` | Todos (en Clásico, `showClock` vive en el panel de información) |
| `showSessionPanel` | Todos (selector de sesión) |
| `showKeyboard` | Todos (selector de teclado e idioma) |
| `showPower` | Todos |
| `showInfoPanel`, `showFooter`, `sessionPanelExpanded` | Solo Clásico |
| `singleToolbar` | Solo Tarjeta única |
| `showGreeting`, `auroraMotion` | Solo Aurora Glass. `auroraMotion` apaga luces, anillo y olas animados (útil en máquinas virtuales) |
| `showInfoPanel`, `sessionPanelExpanded` | No aplican a Aurora Glass y se ocultan de los ajustes cuando está activo |

## Cómo añadir un estilo nuevo

1. Crea `Layouts/MiLayout.qml` con la interfaz del contrato.
2. Añade un `Component` para él en `Ui/Scene.qml` y una condición en el `sourceComponent` del `Loader`.
3. Añade el valor en el `Choice` de `Settings/InterfacePage.qml` y el texto `layoutMiEstilo` en ambos idiomas de `Core/Strings.qml`.
4. Reutiliza los componentes de `Ui/` en lugar de copiar código.
5. Pruébalo con `oozelogin-preview`.

## Permisos

El botón de suspender usa `systemctl suspend`. Una regla polkit para el usuario `greeter` permite apagar, reiniciar y suspender.

## Configuración declarativa

Los valores por defecto de cualquier opción se fijan en `services.oozelogin.settings` (NixOS) o en `/etc/oozelogin/settings.json` (Arch), por ejemplo `{ "layoutStyle": "split", "showTagline": false }`. Lo que se guarda desde la ventana de ajustes tiene prioridad.
