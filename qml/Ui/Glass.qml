import QtQuick
import QtQuick.Effects
import "../Core"

Item {
  id: root

  property Item backdrop: null
  property real radius: Config.v.panelRadius
  property real alpha: Config.v.panelOpacity / 100
  property color tint: Config.bg
  property color rim: Qt.rgba(1, 1, 1, 0.07)
  property real rimWidth: 1
  property real halo: 0
  default property alias content: holder.data

  Item {
    id: mask
    anchors.fill: parent
    layer.enabled: true
    layer.smooth: true
    layer.samples: 4
    visible: false
    Rectangle {
      antialiasing: true
      anchors.fill: parent
      radius: root.radius
      color: "black"
    }
  }

  Item {
    id: slice
    anchors.fill: parent
    visible: Config.v.panelBlur && root.backdrop !== null
    layer.enabled: slice.visible
    layer.smooth: true
    layer.effect: MultiEffect {
      maskEnabled: true
      maskSource: mask
      maskThresholdMin: 0.5
      maskSpreadAtMin: 1.0
    }
    ShaderEffectSource {
      anchors.fill: parent
      sourceItem: root.backdrop ? root.backdrop.glass : null
      sourceRect: Qt.rect(root.x, root.y, root.width, root.height)
    }
  }

  Rectangle {
    visible: root.halo > 0
    antialiasing: true
    anchors.fill: parent
    anchors.margins: -3
    radius: root.radius + 3
    color: "transparent"
    border.width: 4
    border.color: Qt.rgba(root.rim.r, root.rim.g, root.rim.b, root.halo)
    z: -1
  }

  Rectangle {

    antialiasing: true
    anchors.fill: parent
    radius: root.radius
    color: Qt.rgba(root.tint.r, root.tint.g, root.tint.b, Config.v.panelBlur ? root.alpha : Math.min(1, root.alpha + 0.25))
    border.width: root.rimWidth
    border.color: root.rim
  }

  Item {
    id: holder
    anchors.fill: parent
  }
}
