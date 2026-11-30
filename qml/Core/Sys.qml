pragma Singleton
import Quickshell
import Quickshell.Io
import QtQuick

Singleton {
  id: root

  readonly property string sessionsDir: Quickshell.env("OOZELOGIN_SESSIONS") || "/run/current-system/sw/share/wayland-sessions"
  readonly property string compositor: Quickshell.env("OOZELOGIN_COMPOSITOR") || ""
  readonly property var layouts: {
    const raw = String(Quickshell.env("OOZELOGIN_LAYOUTS") || "").trim()
    return raw === "" ? [] : raw.split(",").map(s => s.trim()).filter(s => s !== "")
  }

  property bool active: false
  property bool capsLock: false
  property int battery: -1
  property string batteryStatus: ""
  readonly property bool hasBattery: root.battery >= 0
  readonly property bool charging: root.batteryStatus === "Charging" || root.batteryStatus === "Full"

  property var users: []
  property var sessions: []
  property bool usersLoaded: false
  property bool sessionsLoaded: false
  property int layoutIndex: 0

  function reloadUsers() {
    usersProc.running = false
    usersProc.running = true
  }

  function reboot() { powerProc.command = ["systemctl", "reboot"]; powerProc.running = true }
  function poweroff() { powerProc.command = ["systemctl", "poweroff"]; powerProc.running = true }
  function suspend() { powerProc.command = ["systemctl", "suspend"]; powerProc.running = true }

  function cycleLayout() {
    if (root.layouts.length < 2) return
    root.setLayout((root.layoutIndex + 1) % root.layouts.length)
  }

  function setLayout(index) {
    if (index < 0 || index >= root.layouts.length) return
    root.layoutIndex = index
    if (root.compositor === "hyprland")
      layoutProc.command = ["hyprctl", "switchxkblayout", "all", String(root.layoutIndex)]
    else if (root.compositor === "niri")
      layoutProc.command = ["niri", "msg", "action", "switch-layout", String(root.layoutIndex)]
    else
      return
    layoutProc.running = false
    layoutProc.running = true
  }

  Process {
    id: powerProc
  }

  Process {
    id: layoutProc
  }

  Process {
    id: capsProc
    running: root.active
    command: ["sh", "-c", [
      'last=x',
      'while :; do',
      '  s=0',
      '  for f in /sys/class/leds/*::capslock/brightness; do',
      '    [ -r "$f" ] || continue',
      '    read -r v < "$f"',
      '    [ "$v" != 0 ] && s=1',
      '  done',
      '  [ "$s" != "$last" ] && { echo "$s"; last=$s; }',
      '  sleep 0.3',
      'done'
    ].join("\n")]
    stdout: SplitParser {
      onRead: line => { root.capsLock = line.trim() === "1" }
    }
  }

  Process {
    id: statsProc
    running: root.active && Config.v.showTopBar
    command: ["sh", "-c", [
      'while :; do',
      '  bp=-1; bs=""',
      '  for b in /sys/class/power_supply/BAT*; do [ -r "$b/capacity" ] && { bp=$(cat "$b/capacity"); bs=$(cat "$b/status" 2>/dev/null); break; }; done',
      '  echo "$bp|$bs"',
      '  sleep 5',
      'done'
    ].join("\n")]
    stdout: SplitParser {
      onRead: line => {
        const p = line.split("|")
        if (p.length < 2) return
        root.battery = parseInt(p[0])
        root.batteryStatus = String(p[1]).trim()
      }
    }
  }

  Process {
    id: usersProc
    running: true
    command: ["sh", "-c", [
      'D="$1"',
      'getent passwd | awk -F: \'$3>=1000 && $3<60000 && $7!~/(nologin|false)$/ {print $1"|"$5"|"$6}\' | while IFS="|" read -r u g h; do',
      '  a=""',
      '  for p in "$D"/avatars/"$u".* "/var/lib/AccountsService/icons/$u" "$h/.face"; do [ -r "$p" ] && [ -f "$p" ] && { a="$p"; break; }; done',
      '  echo "$u|${g%%,*}|$a"',
      'done'
    ].join("\n"), "sh", Config.dir]
    stdout: StdioCollector {
      onStreamFinished: {
        const out = []
        for (const line of this.text.trim().split("\n")) {
          if (line === "") continue
          const p = line.split("|")
          out.push({ name: p[0], real: p[1] || "", avatar: p[2] || "" })
        }
        root.users = out
        root.usersLoaded = true
      }
    }
  }

  Process {
    id: sessionsProc
    running: true
    command: ["sh", "-c", [
      'for f in "$1"/*.desktop; do',
      '  [ -r "$f" ] || continue',
      '  n=$(sed -n "s/^Name=//p" "$f" | head -n1)',
      '  d=$(sed -n "s/^DesktopNames=//p" "$f" | head -n1)',
      '  e=$(sed -n "s/^Exec=//p" "$f" | head -n1)',
      '  [ -n "$e" ] && echo "${f##*/}|$n|$d|$e"',
      'done'
    ].join("\n"), "sh", root.sessionsDir]
    stdout: StdioCollector {
      onStreamFinished: {
        const out = []
        for (const line of this.text.trim().split("\n")) {
          if (line === "") continue
          const i1 = line.indexOf("|")
          const i2 = line.indexOf("|", i1 + 1)
          const i3 = line.indexOf("|", i2 + 1)
          out.push({ id: line.slice(0, i1), name: line.slice(i1 + 1, i2), desktop: line.slice(i2 + 1, i3), exec: line.slice(i3 + 1) })
        }
        if (out.length === 0 && Config.preview) {
          out.push({ id: "hyprland.desktop", name: "Hyprland", desktop: "Hyprland", exec: "Hyprland" })
          out.push({ id: "niri.desktop", name: "Niri", desktop: "niri", exec: "niri-session" })
          out.push({ id: "mango.desktop", name: "MangoWC", desktop: "mango", exec: "mango" })
        }
        root.sessions = out
        root.sessionsLoaded = true
      }
    }
  }
}
