import QtQuick
import QtQuick.Shapes
import "../Core"

Item {
  id: root

  property real u: 1
  property real clock: 0

  readonly property bool moving: Config.v.auroraMotion && root.visible
  readonly property real hue: Config.primary.hslHue >= 0 ? Config.primary.hslHue : 0.58
  readonly property color tintA: Qt.hsla(root.hue, 0.75, 0.62, 1)
  readonly property color tintB: Qt.hsla((root.hue + 0.14) % 1, 0.70, 0.60, 1)
  readonly property color tintC: Qt.hsla((root.hue + 0.86) % 1, 0.65, 0.64, 1)

  NumberAnimation on clock {
    from: 0
    to: 1
    duration: 60000
    loops: Animation.Infinite
    running: root.moving
  }

  component Blob: Shape {
    id: blob

    property color tint: "white"
    property real alpha: 0.25
    property real baseX: 0
    property real baseY: 0
    property real ampX: 0
    property real ampY: 0
    property int period: 20000
    property bool moving: false
    property real t: 0

    x: blob.baseX + blob.t * blob.ampX
    y: blob.baseY + blob.t * blob.ampY

    SequentialAnimation on t {
      running: blob.moving
      loops: Animation.Infinite
      NumberAnimation { from: -1; to: 1; duration: blob.period; easing.type: Easing.InOutSine }
      NumberAnimation { from: 1; to: -1; duration: blob.period; easing.type: Easing.InOutSine }
    }

    ShapePath {
      strokeColor: "transparent"
      fillGradient: RadialGradient {
        centerX: blob.width / 2
        centerY: blob.height / 2
        centerRadius: Math.min(blob.width, blob.height) / 2
        focalX: blob.width / 2
        focalY: blob.height / 2
        GradientStop { position: 0.0; color: Qt.rgba(blob.tint.r, blob.tint.g, blob.tint.b, blob.alpha) }
        GradientStop { position: 0.55; color: Qt.rgba(blob.tint.r, blob.tint.g, blob.tint.b, blob.alpha * 0.35) }
        GradientStop { position: 1.0; color: Qt.rgba(blob.tint.r, blob.tint.g, blob.tint.b, 0) }
      }
      PathSvg { path: "M 0 0 L " + blob.width + " 0 L " + blob.width + " " + blob.height + " L 0 " + blob.height + " Z" }
    }
  }

  Blob {
    tint: root.tintA
    alpha: 0.30
    width: root.width * 0.85
    height: width
    baseX: -root.width * 0.22
    baseY: -root.height * 0.50
    ampX: root.width * 0.08
    ampY: root.height * 0.06
    period: 19000
    moving: root.moving
  }

  Blob {
    tint: root.tintB
    alpha: 0.24
    width: root.width * 0.75
    height: width
    baseX: root.width * 0.42
    baseY: -root.height * 0.30
    ampX: -root.width * 0.07
    ampY: root.height * 0.09
    period: 23000
    moving: root.moving
  }

  Blob {
    tint: root.tintC
    alpha: 0.22
    width: root.width * 0.9
    height: width
    baseX: root.width * 0.05
    baseY: root.height * 0.38
    ampX: root.width * 0.09
    ampY: -root.height * 0.05
    period: 27000
    moving: root.moving
  }

  Repeater {
    model: root.moving ? 16 : 0

    delegate: Rectangle {
      id: mote
      required property int index
      readonly property real p: (root.clock * (3 + mote.index % 4) + mote.index * 0.137) % 1
      readonly property real sz: (2 + (mote.index * 7) % 4) * root.u

      antialiasing: true
      width: mote.sz
      height: mote.sz
      radius: mote.sz / 2
      color: "white"
      x: ((mote.index * 61) % 100) / 100 * root.width + Math.sin(mote.p * Math.PI * 2) * 14 * root.u
      y: root.height * (1.02 - mote.p * 0.9)
      opacity: Math.sin(mote.p * Math.PI) * 0.55
    }
  }
}
