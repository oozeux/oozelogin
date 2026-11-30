import Quickshell
import QtQuick
import "../Core"

Item {
  id: root

  property real u: 1
  property real timeSize: 78

  readonly property real padX: 30 * root.u
  readonly property real padY: 20 * root.u
  readonly property real contentW: Math.max(metrics.advanceWidth, dateRow.implicitWidth)
  readonly property real hue: Config.primary.hslHue >= 0 ? Config.primary.hslHue : 0.58

  implicitWidth: root.padX * 2 + 14 * root.u + root.contentW
  implicitHeight: root.padY * 2 + col.implicitHeight

  SystemClock {
    id: clock
    precision: SystemClock.Minutes
  }

  TextMetrics {
    id: metrics
    font.family: Config.fontFamily
    font.pixelSize: root.timeSize * root.u
    font.weight: Font.ExtraLight
    text: "88:88"
  }

  Rectangle {
    antialiasing: true
    x: root.padX * 0.55
    y: root.padY
    width: 4 * root.u
    height: root.height - root.padY * 2
    radius: width / 2
    gradient: Gradient {
      GradientStop { position: 0.0; color: Qt.rgba(1, 1, 1, 0.9) }
      GradientStop { position: 1.0; color: Qt.rgba(Config.primary.r, Config.primary.g, Config.primary.b, 0.35) }
    }
  }

  Column {
    id: col
    x: root.padX + 14 * root.u
    y: root.padY
    spacing: 0

    Label {
      width: root.contentW
      text: Strings.time(clock.date, Config.v.clock24h)
      font.pixelSize: root.timeSize * root.u
      font.weight: Font.ExtraLight
      elide: Text.ElideNone
      horizontalAlignment: Text.AlignLeft
      color: Qt.tint(Config.text, Qt.rgba(Config.primary.r, Config.primary.g, Config.primary.b, 0.3))
    }

    Row {
      id: dateRow
      spacing: 10 * root.u

      Icon {
        anchors.verticalCenter: parent.verticalCenter
        glyph: Glyph.calendar
        font.pixelSize: 18 * root.u
        color: Config.iconSoft
      }
      Label {
        anchors.verticalCenter: parent.verticalCenter
        text: Strings.longDate(clock.date)
        font.pixelSize: 18 * root.u
        elide: Text.ElideNone
        color: Config.textSoft
      }
    }
  }
}
