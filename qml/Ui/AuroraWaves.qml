import QtQuick
import QtQuick.Shapes
import "../Core"

Item {
  id: root

  property real u: 1

  readonly property bool moving: Config.v.auroraMotion && root.visible

  clip: true
  height: 130 * u

  component Wave: Shape {
    id: wave

    property real span: 0
    property real period: 600
    property real amp: 16
    property real base: 60
    property real lineWidth: 1
    property int duration: 26000
    property bool reverse: false
    property bool moving: false
    property color lineColor: Qt.rgba(1, 1, 1, 0.25)
    property color fillTop: Qt.rgba(1, 1, 1, 0.10)
    property color fillBottom: Qt.rgba(1, 1, 1, 0.02)
    readonly property int steps: Math.ceil(wave.span / (wave.period / 2)) + 2

    function crest() {
      let d = "M 0 " + wave.base + " Q " + (wave.period / 4) + " " + (wave.base - wave.amp) + " " + (wave.period / 2) + " " + wave.base
      for (let i = 2; i <= wave.steps; i++) d += " T " + (i * wave.period / 2) + " " + wave.base
      return d
    }

    anchors.bottom: parent.bottom
    width: wave.steps * wave.period / 2
    layer.enabled: true
    layer.samples: 4

    NumberAnimation on x {
      from: wave.reverse ? -wave.period : 0
      to: wave.reverse ? 0 : -wave.period
      duration: wave.duration
      loops: Animation.Infinite
      running: wave.moving
    }

    ShapePath {
      strokeColor: "transparent"
      fillGradient: LinearGradient {
        x1: 0
        y1: wave.base - wave.amp
        x2: 0
        y2: wave.height
        GradientStop { position: 0.0; color: wave.fillTop }
        GradientStop { position: 1.0; color: wave.fillBottom }
      }
      PathSvg { path: wave.crest() + " L " + (wave.steps * wave.period / 2) + " " + wave.height + " L 0 " + wave.height + " Z" }
    }

    ShapePath {
      strokeColor: wave.lineColor
      strokeWidth: wave.lineWidth
      fillColor: "transparent"
      PathSvg { path: wave.crest() }
    }
  }

  Wave {
    height: root.height
    span: root.width + period
    period: root.width * 0.7
    amp: 18 * root.u
    base: 70 * root.u
    lineWidth: 1.2 * root.u
    duration: 30000
    moving: root.moving
    lineColor: Qt.rgba(1, 1, 1, 0.22)
    fillTop: Qt.rgba(1, 1, 1, 0.09)
    fillBottom: Qt.rgba(1, 1, 1, 0.02)
  }

  Wave {
    height: root.height
    span: root.width + period
    period: root.width * 0.46
    amp: 12 * root.u
    base: 86 * root.u
    lineWidth: 1 * root.u
    duration: 22000
    reverse: true
    moving: root.moving
    lineColor: Qt.rgba(Config.primary.r, Config.primary.g, Config.primary.b, 0.35)
    fillTop: Qt.rgba(Config.primary.r, Config.primary.g, Config.primary.b, 0.12)
    fillBottom: Qt.rgba(Config.primary.r, Config.primary.g, Config.primary.b, 0.02)
  }
}
