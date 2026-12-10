import QtQuick
import QtQuick.Layouts
import "../Core"

Rectangle {
  id: root

  property real u: 1
  property string glyph: ""
  property string title: ""
  property string value: ""

  antialiasing: true
  implicitHeight: 64 * u
  radius: 14 * u
  color: Qt.rgba(Config.bg.r, Config.bg.g, Config.bg.b, 0.45)
  border.width: 1
  border.color: Qt.rgba(Config.primary.r, Config.primary.g, Config.primary.b, 0.14)

  RowLayout {
    anchors.fill: parent
    anchors.leftMargin: 16 * root.u
    anchors.rightMargin: 16 * root.u
    spacing: 14 * root.u

    Icon {
      glyph: root.glyph
      font.pixelSize: 22 * root.u
      color: Config.primary
    }

    ColumnLayout {
      Layout.fillWidth: true
      spacing: 2 * root.u
      SectionLabel { u: root.u; text: root.title; Layout.fillWidth: true }
      Label { text: root.value; font.pixelSize: 16 * root.u; Layout.fillWidth: true }
    }
  }
}
