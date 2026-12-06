import Quickshell
import QtQuick
import "../Core"

Item {
  id: root

  property real u: 1
  property real timeSize: 96

  implicitWidth: col.implicitWidth
  implicitHeight: col.implicitHeight

  SystemClock {
    id: clock
    precision: SystemClock.Minutes
  }

  Column {
    id: col
    spacing: 0

    Label {
      text: Strings.time(clock.date, Config.v.clock24h)
      font.pixelSize: root.timeSize * root.u
      font.weight: Font.ExtraLight
      elide: Text.ElideNone
      color: Qt.tint(Config.text, Qt.rgba(Config.primary.r, Config.primary.g, Config.primary.b, 0.3))
      layer.enabled: true
      layer.effect: ShadowFx {}
    }

    Row {
      x: 4 * root.u
      spacing: 10 * root.u

      Icon {
        anchors.verticalCenter: parent.verticalCenter
        glyph: Glyph.calendar
        font.pixelSize: 20 * root.u
        color: Config.iconSoft
      }
      Label {
        anchors.verticalCenter: parent.verticalCenter
        text: Strings.longDate(clock.date)
        font.pixelSize: 20 * root.u
        elide: Text.ElideNone
        color: Config.textSoft
        layer.enabled: true
        layer.effect: ShadowFx {}
      }
    }
  }
}
