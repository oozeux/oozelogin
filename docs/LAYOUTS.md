# OozeLogin: estilos de pantalla

Este documento explica cómo está organizada la pantalla de inicio de sesión, qué hace cada bloque y cómo añadir un estilo nuevo. El código QML no lleva comentarios; la explicación vive aquí.

## Estilos disponibles

| Valor de `layoutStyle` | Nombre | Descripción |
|---|---|---|
| `single` | Tarjeta única | Una tarjeta de cristal centrada. El avatar sobresale por arriba. Contiene nombre, reloj, contraseña, estado y controles. |
| `split` | Dashboard | Reloj a la izquierda, divisor vertical, tarjeta de acceso y panel lateral con sesión, teclado, reiniciar y apagar. |
| `ambient` | Minimalista | Sin tarjeta. Reloj grande, avatar, nombre y contraseña sobre el fondo. Luna, reiniciar y apagar arriba a la derecha; sesión y teclado abajo a la derecha. |
| `classic` (por defecto) | Clásico | El diseño anterior: panel de información a la izquierda, panel de sesión a la derecha y acceso al centro. |
| `aurora` | Aurora Glass | Fondo con luces de aurora y partículas, reloj en tarjeta de cristal arriba a la izquierda, energía arriba a la derecha, avatar con anillo giratorio, saludo entre líneas, nombre, campo de cristal y debajo sesión y teclado, todo sobre olas de varias capas. |
| `core` | Ooze Core | Un módulo grande de cristal en el centro que lo reúne casi todo en tres columnas: reloj y datos del equipo, acceso, y sesión, teclado y energía. Los botones se derriten al pulsarlos y se vuelven a formar. |

Se cambia desde **Ajustes > Interfaz > Estilo de pantalla** o con `layoutStyle = "split"` en la configuración declarativa (ver abajo). Un valor desconocido cae a `classic`. Clásico es el estilo por defecto porque es el que menos carga gráfica tiene: no usa luces, partículas, olas ni animaciones continuas, así que funciona bien en equipos modestos y máquinas virtuales.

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

**SingleCardLayout**: barra superior plana sin la parte derecha, tres `PowerButton` circulares arriba a la derecha (suspender, reiniciar y apagar en color de error), tarjeta `Glass` (nombre, `ClockBlock`, `PasswordField`, `StatusLine`, `ControlBar` sin energía, `UserChips`), `AvatarHalo` de 120 montado sobre el borde superior, barra de controles opcional debajo, frase inferior y puntos de fondo. Opción `singleToolbar`: `inside` (dentro de la tarjeta) o `below` (en una pastilla debajo).

**SplitLayout**: `ClockBlock`, divisor degradado, tarjeta de acceso y panel lateral con una `SectionLabel` de sesión, `SessionDrop`, `LanguageDrop`, una `SectionLabel` de energía y dos `PowerButton` en modo fila (apagar con `danger`). El conjunto se centra y se ajusta si falta el reloj o el panel.

**AmbientLayout**: `ClockBlock` con sombra, avatar, nombre en `Pill`, campo de contraseña, estado, tres `PowerButton` circulares arriba a la derecha y un `ControlBar` sin energía abajo a la derecha.

**AuroraLayout**: `AuroraLights` y `AuroraWaves` de fondo, `TopBar` plana, `AuroraClock` dentro de una tarjeta `Glass` arriba a la izquierda y tres `PowerButton` arriba a la derecha. En el centro, de arriba abajo: `AuroraAvatar`, saludo (`Strings.greeting`) entre dos líneas, nombre, campo de contraseña dentro de un `Glass` con borde de acento, `StatusLine`, `ControlBar` (sesión y teclado, menús hacia abajo) y `UserChips`. Abajo: `Tagline`, marca inferior y `Dots`. El bloque central se centra en vertical, algo por debajo del medio, y nunca invade las olas. Las posiciones se calculan a mano porque el `Glass` debe ser hijo directo del layout.

**CoreLayout**: un único `Glass` (`core`) centrado, de hasta 1180 × 680 a escala 1, que se encoge si la pantalla es más pequeña. Dentro, un `ColumnLayout` con dos filas:

- Fila principal (`RowLayout`) con tres columnas separadas por líneas finas de acento:
  - Izquierda: `ClockBlock` y tres `InfoCell` (batería, solo si hay; número de sesiones; número de usuarios).
  - Centro: `AvatarHalo` de 140, saludo según la hora, nombre, `PasswordField`, `StatusLine` y `UserChips`, centrados en vertical.
  - Derecha: `SectionLabel` y `SessionDrop`, `SectionLabel` y `LanguageDrop`, `SectionLabel` y tres `PowerButton` circulares creados con un `Repeater`.
- Pie: hoja y marca con el sufijo «core» a la izquierda y el aviso `coreWarning` a la derecha.

Fuera del módulo quedan `Tagline` y `Dots`.

Cada botón de la columna derecha lleva un `Melt` como hijo. Cuándo se derrite:

| Botón | Comportamiento |
|---|---|
| `SessionDrop`, `LanguageDrop` | Abren el menú con normalidad. Se derriten al cerrarse, es decir, al elegir una opción o al pulsar otra vez. Así el menú no desaparece mientras se usa. |
| Suspender | Se derrite al pulsar. |
| Reiniciar, apagar | El primer clic hace un `wobble` (se aplasta y rebota) y muestra «¿Seguro?». El clic de confirmación lo derrite. |

Con `coreMelt` desactivado, `Melt` no hace nada y los botones se comportan como en los demás estilos.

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
| `PowerButton` | Reiniciar, apagar o suspender. Pide confirmación con un segundo clic en 3 segundos. En vista previa no ejecuta nada. `danger` pinta icono y texto con el color de error. Emite `tapped()` en cada clic, antes de decidir si confirma o ejecuta. |
| `SectionLabel` | Etiqueta pequeña en mayúsculas con espaciado, para titular grupos de controles. |
| `InfoCell` | Celda con icono, título (`SectionLabel`) y valor. La usa Ooze Core para los datos del equipo. |
| `Melt` | Efecto de derretido. Se coloca como hijo del elemento a animar (`target` es su padre por defecto) y le asigna una `Scale` con origen arriba y una `Translate`. `run()` aplasta, estira hacia abajo, desplaza y desvanece el elemento; si `reform` es verdadero, tras `restMs` vuelve a crecer desde un charco con rebote. `wobble()` es una sacudida corta. No hace nada si `coreMelt` está apagado o si ya hay una animación en curso. No debe usarse en elementos que ya tengan su propio `transform`, como `PasswordField`. |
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
| `showGreeting` | Aurora Glass y Ooze Core |
| `coreMelt` | Solo Ooze Core. Activa o desactiva los botones que se derriten |
| `auroraMotion` | Solo Aurora Glass. `auroraMotion` apaga luces, anillo y olas animados (útil en máquinas virtuales) |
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

## Cambios del rework visual

| Archivo | Cambio |
|---|---|
| `Ui/PasswordField.qml` | El borde en reposo usa el color de acento con poca opacidad en lugar de blanco, en todos los estilos. |
| `Ui/PowerButton.qml` | Nuevas propiedades `danger` y señal `tapped()`. |
| `Layouts/SingleCardLayout.qml` | Energía arriba a la derecha, fuera de la tarjeta; la barra de controles solo lleva sesión y teclado; avatar más pequeño. La barra superior ya no muestra su parte derecha. |
| `Layouts/SplitLayout.qml` | Títulos de sección en el panel lateral y apagar en color de error. |
| `Layouts/CoreLayout.qml` | Estilo nuevo `core`. |
| `Ui/Melt.qml`, `Ui/SectionLabel.qml`, `Ui/InfoCell.qml` | Componentes nuevos. |
| `Ui/Scene.qml` | Carga `CoreLayout` cuando `layoutStyle` es `core`. |
| `Core/Config.qml` | Valor por defecto `coreMelt: true`. |
| `Core/Strings.qml` | Textos en español e inglés para el estilo nuevo, las secciones y las celdas. |
| `Settings/InterfacePage.qml` | Opción Ooze Core en el selector de estilo e interruptor de botones que se derriten. |
| `Core/Config.qml`, `Ui/Scene.qml` | El estilo por defecto y el de respaldo para valores desconocidos pasa de `single` a `classic`. |
| `Settings/InterfacePage.qml` | Clásico aparece primero en el selector de estilo. |
