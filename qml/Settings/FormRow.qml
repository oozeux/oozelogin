import QtQuick
import QtQuick.Layouts
import "../Core"
import "../Ui"

Item {
  id: root

  property string label: ""
  property string hint: ""
  property bool last: false
  default property alias control: slot.data

  readonly property real textWidth: Math.max(0, width - slot.width - 48)

  Layout.fillWidth: true
  implicitHeight: Math.max(54, textCol.implicitHeight + 24)

  Column {
    id: textCol
    x: 16
    width: root.textWidth
    anchors.verticalCenter: parent.verticalCenter
    spacing: 2

    Label {
      width: parent.width
      text: root.label
      font.pixelSize: 15
    }
    Label {
      visible: root.hint !== ""
      width: parent.width
      text: root.hint
      font.pixelSize: 12
      color: Config.subtext
      wrapMode: Text.WordWrap
      elide: Text.ElideNone
    }
  }

  Row {
    id: slot
    anchors.right: parent.right
    anchors.rightMargin: 16
    anchors.verticalCenter: parent.verticalCenter
    spacing: 8
  }

  Rectangle {
    antialiasing: true
    visible: !root.last
    anchors.left: parent.left
    anchors.right: parent.right
    anchors.bottom: parent.bottom
    anchors.leftMargin: 16
    anchors.rightMargin: 16
    height: 1
    color: Qt.rgba(1, 1, 1, 0.06)
  }
}
