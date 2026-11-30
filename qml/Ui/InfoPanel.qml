import Quickshell
import QtQuick
import QtQuick.Layouts
import "../Core"

Glass {
  id: root

  property real u: 1
  readonly property real pad: 26 * u

  width: 300 * u
  height: col.implicitHeight + pad * 2

  SystemClock {
    id: clock
    precision: SystemClock.Minutes
  }

  ColumnLayout {
    id: col
    x: root.pad
    y: root.pad
    width: root.width - root.pad * 2
    spacing: 8 * root.u

    Label {
      visible: Config.v.showClock
      text: Strings.time(clock.date, Config.v.clock24h)
      font.pixelSize: 84 * root.u
      font.weight: Font.Thin
      color: Qt.tint(Config.text, Qt.rgba(Config.primary.r, Config.primary.g, Config.primary.b, 0.38))
      Layout.fillWidth: true
    }

    Label {
      visible: Config.v.showClock
      text: Strings.longDate(clock.date)
      font.pixelSize: 19 * root.u
      Layout.fillWidth: true
    }
  }
}
