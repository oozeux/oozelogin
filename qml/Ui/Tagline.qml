import Quickshell
import QtQuick
import QtQuick.Layouts
import "../Core"

RowLayout {
  id: root

  property real u: 1

  readonly property string message: Config.v.rotatingMessages ? Strings.message(clock.date.getHours(), Config.randomSeed) : Config.v.tagline

  spacing: 26 * u
  visible: Config.v.showTagline && root.message !== ""

  SystemClock {
    id: clock
    precision: SystemClock.Minutes
  }

  Rectangle {

    antialiasing: true
    Layout.preferredWidth: 64 * root.u
    Layout.preferredHeight: 1
    color: Qt.rgba(Config.primary.r, Config.primary.g, Config.primary.b, 0.55)
  }

  Pill {
    u: root.u
    text: root.message.toUpperCase()
    pixelSize: 13
    letterSpacing: 4
    textColor: Qt.tint(Config.text, Qt.rgba(Config.primary.r, Config.primary.g, Config.primary.b, 0.4))
    opacityBoost: -0.2
  }

  Rectangle {

    antialiasing: true
    Layout.preferredWidth: 64 * root.u
    Layout.preferredHeight: 1
    color: Qt.rgba(Config.primary.r, Config.primary.g, Config.primary.b, 0.55)
  }
}
