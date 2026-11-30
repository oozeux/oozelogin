import QtQuick
import QtQuick.Shapes
import "../Core"

Item {
  id: root

  property real u: 1
  property real size: 140

  readonly property real d: root.size * root.u
  readonly property real ringD: root.d + 24 * root.u
  readonly property bool moving: Config.v.auroraMotion && root.visible
  readonly property real hue: Config.primary.hslHue >= 0 ? Config.primary.hslHue : 0.58
  readonly property color tintB: Qt.hsla((root.hue + 0.14) % 1, 0.70, 0.62, 1)
  readonly property color tintC: Qt.hsla((root.hue + 0.86) % 1, 0.65, 0.64, 1)

  implicitWidth: root.ringD + 40 * root.u
  implicitHeight: root.ringD + 40 * root.u
  width: implicitWidth
  height: implicitHeight

  function ringPath(w, t) {
    const c = w / 2
    const ro = c - 0.5
    const ri = ro - t
    return "M " + (c - ro) + " " + c + " A " + ro + " " + ro + " 0 1 0 " + (c + ro) + " " + c + " A " + ro + " " + ro + " 0 1 0 " + (c - ro) + " " + c
      + " Z M " + (c - ri) + " " + c + " A " + ri + " " + ri + " 0 1 0 " + (c + ri) + " " + c + " A " + ri + " " + ri + " 0 1 0 " + (c - ri) + " " + c + " Z"
  }

  Shape {
    id: glow
    anchors.centerIn: parent
    width: root.ringD * 1.9
    height: width

    SequentialAnimation on opacity {
      running: root.moving
      loops: Animation.Infinite
      NumberAnimation { from: 0.55; to: 1; duration: 3200; easing.type: Easing.InOutSine }
      NumberAnimation { from: 1; to: 0.55; duration: 3200; easing.type: Easing.InOutSine }
    }

    ShapePath {
      strokeColor: "transparent"
      fillGradient: RadialGradient {
        centerX: glow.width / 2
        centerY: glow.height / 2
        centerRadius: glow.width / 2
        focalX: glow.width / 2
        focalY: glow.height / 2
        GradientStop { position: 0.0; color: Qt.rgba(Config.primary.r, Config.primary.g, Config.primary.b, 0.0) }
        GradientStop { position: 0.45; color: Qt.rgba(Config.primary.r, Config.primary.g, Config.primary.b, 0.26) }
        GradientStop { position: 1.0; color: Qt.rgba(Config.primary.r, Config.primary.g, Config.primary.b, 0) }
      }
      PathSvg { path: "M 0 0 L " + glow.width + " 0 L " + glow.width + " " + glow.height + " L 0 " + glow.height + " Z" }
    }
  }

  Rectangle {
    antialiasing: true
    anchors.centerIn: parent
    width: root.ringD + 22 * root.u
    height: width
    radius: width / 2
    color: "transparent"
    border.width: 1
    border.color: Qt.rgba(Config.primary.r, Config.primary.g, Config.primary.b, 0.22)
  }

  Shape {
    id: ring
    anchors.centerIn: parent
    width: root.ringD
    height: width
    antialiasing: true
    layer.enabled: true
    layer.smooth: true
    layer.samples: 8
    layer.textureSize: Qt.size(Math.ceil(width * 2), Math.ceil(height * 2))

    RotationAnimation on rotation {
      from: 0
      to: 360
      duration: 16000
      loops: Animation.Infinite
      running: root.moving
    }

    ShapePath {
      strokeColor: "transparent"
      fillRule: ShapePath.OddEvenFill
      fillGradient: ConicalGradient {
        centerX: ring.width / 2
        centerY: ring.height / 2
        angle: 0
        GradientStop { position: 0.0; color: Qt.rgba(Config.primary.r, Config.primary.g, Config.primary.b, 0.95) }
        GradientStop { position: 0.30; color: Qt.rgba(root.tintB.r, root.tintB.g, root.tintB.b, 0.9) }
        GradientStop { position: 0.55; color: Qt.rgba(Config.primary.r, Config.primary.g, Config.primary.b, 0.14) }
        GradientStop { position: 0.80; color: Qt.rgba(root.tintC.r, root.tintC.g, root.tintC.b, 0.85) }
        GradientStop { position: 1.0; color: Qt.rgba(Config.primary.r, Config.primary.g, Config.primary.b, 0.95) }
      }
      PathSvg { path: root.ringPath(ring.width, 3 * root.u) }
    }
  }

  Rectangle {
    antialiasing: true
    anchors.centerIn: parent
    width: root.d + 10 * root.u
    height: width
    radius: width / 2
    color: Qt.rgba(Config.bg.r, Config.bg.g, Config.bg.b, 0.55)
  }

  RoundImage {
    anchors.centerIn: parent
    width: root.d
    height: root.d
    source: Auth.avatarSource
  }
}
