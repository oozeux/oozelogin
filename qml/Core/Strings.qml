pragma Singleton
import Quickshell
import QtQuick

Singleton {
  id: root

  property string runtimeLang: ""

  readonly property string detected: {
    const l = String(Quickshell.env("LANG") || Quickshell.env("LANGUAGE") || "en").toLowerCase()
    return l.indexOf("es") === 0 ? "es" : "en"
  }
  readonly property string lang: {
    if (root.runtimeLang !== "") return root.runtimeLang
    const c = Config.v.language
    return (c === "es" || c === "en") ? c : root.detected
  }

  readonly property var languages: [
    { code: "es", name: "Español" },
    { code: "en", name: "English" }
  ]

  readonly property var tables: ({
    es: {
      session: "Sesión",
      panelsHint: "Panel de información y marca inferior solo aplican al estilo Clásico. Reloj, sesión, teclado y energía aplican a todos.",
      layoutSection: "Estilo de pantalla",
      layoutSectionHint: "Elige cómo se organiza la pantalla de inicio de sesión.",
      layoutStyle: "Estilo",
      layoutSingle: "Tarjeta única",
      layoutSplit: "Dashboard",
      layoutAmbient: "Minimalista",
      layoutClassic: "Clásico",
      layoutAurora: "Aurora Glass",
      layoutCore: "Ooze Core",
      coreMelt: "Botones que se derriten",
      coreMeltHint: "Cada botón gotea y se vuelve a formar al pulsarlo",
      coreWarning: "Cuidado: los botones se derriten al pulsarlos",
      sectionSession: "Sesión",
      sectionKeyboard: "Teclado",
      sectionPower: "Energía",
      cellBattery: "Batería",
      cellSessions: "Sesiones",
      cellUsers: "Usuarios",
      auroraSection: "Aurora Glass",
      showGreeting: "Saludo según la hora",
      rotatingMessages: "Mensajes variados",
      rotatingMessagesHint: "20 frases distintas según idioma y hora. Desactívalo para usar tu propia frase",
      auroraMotion: "Animaciones de aurora",
      auroraMotionHint: "Luces, anillo y olas en movimiento. Desactívalo en equipos lentos o máquinas virtuales",
      greetMorning: "Buenos días",
      greetAfternoon: "Buenas tardes",
      greetEvening: "Buenas noches",
      singleToolbar: "Controles de la tarjeta",
      toolbarInside: "Dentro",
      toolbarBelow: "Debajo",
      suspend: "Suspender",
      keyboardLabel: "Teclado",
      interfaceLanguage: "Idioma de la interfaz",
      langKeyboard: "Idioma / Teclado",
      password: "Contraseña",
      restart: "Reiniciar",
      shutdown: "Apagar",
      sure: "¿Seguro?",
      wrong: "Contraseña incorrecta",
      authError: "No se pudo iniciar sesión",
      checking: "Verificando…",
      starting: "Iniciando sesión…",
      capsOn: "Bloq Mayús activado",
      previewHint: "Vista previa: contraseña de prueba «ooze»",
      kbLatam: "Español (Latinoamérica)",
      kbEs: "Español (España)",
      kbUs: "English (US)",
      kbGb: "English (UK)",
      kbBr: "Português (Brasil)",
      kbDe: "Deutsch",
      kbFr: "Français",
      kbIt: "Italiano",
      noSessions: "Sin sesiones",
      user: "Usuario",
      settingsTitle: "Ajustes de OozeLogin",
      navAppearance: "Apariencia",
      navInterface: "Interfaz",
      navAccess: "Acceso",
      navOozeShell: "OozeShell",
      preview: "Probar",
      reload: "Recargar",
      notWritable: "No hay permiso de escritura en {dir}. Revisa que tu usuario esté en el grupo configurado.",
      wallpaper: "Fondo",
      wallpaperHint: "Imágenes guardadas en la carpeta del greeter. Haz clic para elegir.",
      wallpaperNone: "Sin imágenes todavía",
      addImage: "Agregar imagen",
      addImageHint: "Ruta de una imagen para copiarla al greeter",
      add: "Agregar",
      wallpaperMode: "Modo de fondo",
      modeFixed: "Fijo",
      modeRandom: "Aleatorio",
      modeSync: "OozeShell",
      bgBlur: "Desenfoque del fondo",
      bgDim: "Oscurecer fondo",
      panelBlur: "Cristal desenfocado en paneles",
      panelBlurHint: "Desactívalo en equipos lentos o máquinas virtuales",
      panelOpacity: "Opacidad de paneles",
      panelRadius: "Redondeo de paneles",
      uiScale: "Escala de la interfaz",
      colors: "Colores",
      themeSource: "Origen del tema",
      themeCustom: "Personalizado",
      themeOoze: "OozeShell",
      colorBg: "Fondo",
      colorSurface: "Superficie",
      colorPrimary: "Acento",
      colorText: "Texto",
      colorSubtext: "Texto secundario",
      colorError: "Error",
      colorOnPrimary: "Texto sobre acento",
      font: "Fuente",
      fontHint: "Vacío usa la fuente del sistema",
      panels: "Paneles",
      showTopBar: "Barra superior",
      showInfoPanel: "Panel de información",
      showClock: "Reloj en el panel",
      showSessionPanel: "Panel de sesión",
      showKeyboard: "Idioma y teclado",
      showPower: "Reiniciar y apagar",
      showUsers: "Lista de usuarios",
      showTagline: "Frase inferior",
      showFooter: "Marca inferior",
      showDots: "Indicadores de fondo",
      labelBubbles: "Globos detrás de los textos",
      bubbleOpacity: "Opacidad de los globos",
      sessionPanelExpanded: "Panel de sesión expandido al iniciar",
      clock24h: "Reloj de 24 horas",
      texts: "Textos",
      brand: "Nombre",
      subtitle: "Subtítulo",
      tagline: "Frase",
      footerBrand: "Marca inferior",
      language: "Idioma",
      langAuto: "Automático",
      remember: "Recordar",
      rememberUser: "Recordar el último usuario",
      rememberSession: "Recordar la última sesión",
      defaultSession: "Sesión por defecto",
      defaultSessionAuto: "Automática",
      syncTitle: "Conexión con OozeShell",
      syncHint: "Copia colores, fondo y foto de perfil de tu OozeShell para que el login coincida con tu escritorio.",
      syncNow: "Sincronizar ahora",
      syncRunning: "Sincronizando…",
      syncDone: "Sincronizado",
      syncFail: "Falló la sincronización",
      syncNoAvatar: "Sincronizado, pero no se encontró la foto de perfil",
      syncDetails: "Detalles",
      syncStatus: "Último fondo sincronizado",
      syncNever: "Todavía no se ha sincronizado",
      syncAvatar: "Foto de perfil",
      syncAvatarHint: "Se copia al greeter para tu usuario",
      useOozeColors: "Usar colores de OozeShell",
      useOozeWall: "Usar el fondo de OozeShell"
    },
    en: {
      session: "Session",
      panelsHint: "Info panel and bottom brand only apply to the Classic style. Clock, session, keyboard and power apply to all of them.",
      layoutSection: "Screen style",
      layoutSectionHint: "Choose how the login screen is arranged.",
      layoutStyle: "Style",
      layoutSingle: "Single card",
      layoutSplit: "Dashboard",
      layoutAmbient: "Minimal",
      layoutClassic: "Classic",
      layoutAurora: "Aurora Glass",
      layoutCore: "Ooze Core",
      coreMelt: "Melting buttons",
      coreMeltHint: "Each button drips and reforms when pressed",
      coreWarning: "Careful: buttons melt when pressed",
      sectionSession: "Session",
      sectionKeyboard: "Keyboard",
      sectionPower: "Power",
      cellBattery: "Battery",
      cellSessions: "Sessions",
      cellUsers: "Users",
      auroraSection: "Aurora Glass",
      showGreeting: "Time-based greeting",
      rotatingMessages: "Varied messages",
      rotatingMessagesHint: "20 different phrases by language and time of day. Turn off to use your own phrase",
      auroraMotion: "Aurora animations",
      auroraMotionHint: "Moving lights, ring and waves. Turn off on slow machines or virtual machines",
      greetMorning: "Good morning",
      greetAfternoon: "Good afternoon",
      greetEvening: "Good evening",
      singleToolbar: "Card controls",
      toolbarInside: "Inside",
      toolbarBelow: "Below",
      suspend: "Suspend",
      keyboardLabel: "Keyboard",
      interfaceLanguage: "Interface language",
      langKeyboard: "Language / Keyboard",
      password: "Password",
      restart: "Restart",
      shutdown: "Shut down",
      sure: "Sure?",
      wrong: "Wrong password",
      authError: "Could not sign in",
      checking: "Checking…",
      starting: "Signing in…",
      capsOn: "Caps Lock is on",
      previewHint: "Preview: test password is “ooze”",
      kbLatam: "Spanish (Latin America)",
      kbEs: "Spanish (Spain)",
      kbUs: "English (US)",
      kbGb: "English (UK)",
      kbBr: "Portuguese (Brazil)",
      kbDe: "German",
      kbFr: "French",
      kbIt: "Italian",
      noSessions: "No sessions",
      user: "User",
      settingsTitle: "OozeLogin settings",
      navAppearance: "Appearance",
      navInterface: "Interface",
      navAccess: "Access",
      navOozeShell: "OozeShell",
      preview: "Preview",
      reload: "Reload",
      notWritable: "No write permission on {dir}. Make sure your user is in the configured group.",
      wallpaper: "Wallpaper",
      wallpaperHint: "Images stored in the greeter folder. Click to pick one.",
      wallpaperNone: "No images yet",
      addImage: "Add image",
      addImageHint: "Path of an image to copy into the greeter",
      add: "Add",
      wallpaperMode: "Wallpaper mode",
      modeFixed: "Fixed",
      modeRandom: "Random",
      modeSync: "OozeShell",
      bgBlur: "Background blur",
      bgDim: "Background dimming",
      panelBlur: "Blurred glass on panels",
      panelBlurHint: "Turn off on slow machines or virtual machines",
      panelOpacity: "Panel opacity",
      panelRadius: "Panel roundness",
      uiScale: "Interface scale",
      colors: "Colors",
      themeSource: "Theme source",
      themeCustom: "Custom",
      themeOoze: "OozeShell",
      colorBg: "Background",
      colorSurface: "Surface",
      colorPrimary: "Accent",
      colorText: "Text",
      colorSubtext: "Secondary text",
      colorError: "Error",
      colorOnPrimary: "Text on accent",
      font: "Font",
      fontHint: "Empty uses the system font",
      panels: "Panels",
      showTopBar: "Top bar",
      showInfoPanel: "Info panel",
      showClock: "Clock in the panel",
      showSessionPanel: "Session panel",
      showKeyboard: "Language and keyboard",
      showPower: "Restart and shut down",
      showUsers: "User list",
      showTagline: "Bottom tagline",
      showFooter: "Bottom brand",
      showDots: "Wallpaper dots",
      labelBubbles: "Bubbles behind text",
      bubbleOpacity: "Bubble opacity",
      sessionPanelExpanded: "Session panel expanded at start",
      clock24h: "24-hour clock",
      texts: "Texts",
      brand: "Name",
      subtitle: "Subtitle",
      tagline: "Tagline",
      footerBrand: "Bottom brand",
      language: "Language",
      langAuto: "Automatic",
      remember: "Remember",
      rememberUser: "Remember the last user",
      rememberSession: "Remember the last session",
      defaultSession: "Default session",
      defaultSessionAuto: "Automatic",
      syncTitle: "OozeShell connection",
      syncHint: "Copies colors, wallpaper and profile picture from your OozeShell so the login matches your desktop.",
      syncNow: "Sync now",
      syncRunning: "Syncing…",
      syncDone: "Synced",
      syncFail: "Sync failed",
      syncNoAvatar: "Synced, but no profile picture was found",
      syncDetails: "Details",
      syncStatus: "Last synced wallpaper",
      syncNever: "Nothing synced yet",
      syncAvatar: "Profile picture",
      syncAvatarHint: "Copied to the greeter for your user",
      useOozeColors: "Use OozeShell colors",
      useOozeWall: "Use the OozeShell wallpaper"
    }
  })

  readonly property var messages: ({
    es: {
      any: [
        "Un mejor mañana, empieza aquí",
        "Qué bueno verte de nuevo",
        "Tu espacio, a tu manera",
        "Un paso a la vez",
        "Todo está listo para ti",
        "Haz que hoy cuente",
        "Respira hondo, todo va bien",
        "Pequeñas cosas, grandes ideas"
      ],
      morning: [
        "Que tengas una mañana luminosa",
        "Hoy es un buen día para crear",
        "Empieza el día con calma",
        "Café listo, ideas en camino"
      ],
      afternoon: [
        "Sigue así, vas muy bien",
        "Que la tarde te sea ligera",
        "La tarde es tuya",
        "Una pausa, un respiro y a continuar"
      ],
      night: [
        "Descansa, mañana será otro día",
        "La noche es buena compañera",
        "Cierra el día con calma",
        "Silencio, estrellas y buen código"
      ]
    },
    en: {
      any: [
        "A better tomorrow starts here",
        "Good to see you again",
        "Your space, your way",
        "One step at a time",
        "Everything is ready for you",
        "Make today count",
        "Take a deep breath, all is well",
        "Small things, big ideas"
      ],
      morning: [
        "Have a bright morning",
        "Today is a good day to create",
        "Start the day calmly",
        "Coffee is ready, ideas are coming"
      ],
      afternoon: [
        "Keep it up, you are doing great",
        "May the afternoon be light",
        "The afternoon is yours",
        "A pause, a breath, and back at it"
      ],
      night: [
        "Rest up, tomorrow is another day",
        "The night is good company",
        "Wind down the day calmly",
        "Silence, stars and good code"
      ]
    }
  })

  readonly property var days: ({
    es: ["Domingo", "Lunes", "Martes", "Miércoles", "Jueves", "Viernes", "Sábado"],
    en: ["Sunday", "Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday"]
  })
  readonly property var months: ({
    es: ["Enero", "Febrero", "Marzo", "Abril", "Mayo", "Junio", "Julio", "Agosto", "Septiembre", "Octubre", "Noviembre", "Diciembre"],
    en: ["January", "February", "March", "April", "May", "June", "July", "August", "September", "October", "November", "December"]
  })

  function t(key) {
    const tab = root.tables[root.lang] || root.tables.en
    if (tab[key] !== undefined) return tab[key]
    const en = root.tables.en
    return en[key] !== undefined ? en[key] : key
  }

  function longDate(d) {
    const day = root.days[root.lang][d.getDay()]
    const mon = root.months[root.lang][d.getMonth()]
    return root.lang === "es" ? day + ", " + d.getDate() + " de " + mon : day + ", " + mon + " " + d.getDate()
  }

  function shortDate(d) {
    const mon = root.months[root.lang][d.getMonth()].slice(0, 3)
    const m = root.lang === "es" ? mon.toLowerCase() : mon
    return root.lang === "es" ? d.getDate() + " " + m + " " + d.getFullYear() : m + " " + d.getDate() + ", " + d.getFullYear()
  }

  function pad(n) { return n < 10 ? "0" + n : String(n) }

  function time(d, h24) {
    if (h24) return root.pad(d.getHours()) + ":" + root.pad(d.getMinutes())
    const h = d.getHours() % 12 === 0 ? 12 : d.getHours() % 12
    return root.pad(h) + ":" + root.pad(d.getMinutes())
  }

  function greeting(hour) {
    if (hour >= 5 && hour < 12) return root.t("greetMorning")
    if (hour >= 12 && hour < 19) return root.t("greetAfternoon")
    return root.t("greetEvening")
  }

  function period(hour) {
    if (hour >= 5 && hour < 12) return "morning"
    if (hour >= 12 && hour < 19) return "afternoon"
    return "night"
  }

  function messagePool(hour) {
    const set = root.messages[root.lang] || root.messages.en
    return set.any.concat(set[root.period(hour)])
  }

  function message(hour, seed) {
    const pool = root.messagePool(hour)
    return pool[Math.abs(seed) % pool.length]
  }

  function layoutName(code) {
    const base = String(code).split("(")[0].trim()
    const map = { latam: "kbLatam", es: "kbEs", us: "kbUs", gb: "kbGb", br: "kbBr", de: "kbDe", fr: "kbFr", it: "kbIt" }
    return map[base] ? root.t(map[base]) : String(code).toUpperCase()
  }
}
