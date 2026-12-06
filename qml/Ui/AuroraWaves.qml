import QtQuick
import QtQuick.Shapes
import "../Core"

Item {
  id: root

  property real u: 1

  readonly property bool moving: Config.v.auroraMotion && root.visible
  readonly property real hue: Config.primary.hslHue >= 0 ? Config.primary.hslHue : 0.58
  readonly property color tintA: Qt.hsla(root.hue, 0.72, 0.68, 1)
  readonly property color tintB: Qt.hsla((root.hue + 0.86) % 1, 0.70, 0.66, 1)

  clip: true
  height: 300 * u

  component Wave: Shape {
    id: wave

    property real span: 0
    property real period: 600
    property real amp: 16
    property real base: 60
    property real thick: 1.4
    property real glowThick: 7
    property int duration: 30000
    property bool reverse: false
    property bool flip: false
    property bool moving: false
    property real lift: 0
    property int bobDuration: 9000
    property color colorA: "white"
    property color colorB: "white"
    property real lineAlpha: 0.8
    property real glowAlpha: 0.14
    property real fillTop: 0.2
    property real fillBottom: 0.05

    readonly property real half: wave.period / 2
    readonly property int steps: Math.ceil(wave.span / wave.half) + 1
    readonly property real reach: wave.steps * wave.half
    readonly property color tintFrom: wave.flip ? wave.colorB : wave.colorA
    readonly property color tintTo: wave.flip ? wave.colorA : wave.colorB

    function tone(c, a) { return Qt.rgba(c.r, c.g, c.b, a) }

    function forward(dy) {
      const h = wave.half
      const k = wave.amp * 4 / 3
      let d = "M 0 " + (wave.base + dy)
      for (let i = 0; i < wave.steps; i++) {
        const y = wave.base + dy + (i % 2 === 0 ? -k : k)
        d += " C " + (i * h + h * 0.4244) + " " + y + " " + (i * h + h * 0.5756) + " " + y + " " + ((i + 1) * h) + " " + (wave.base + dy)
      }
      return d
    }

    function backward(dy) {
      const h = wave.half
      const k = wave.amp * 4 / 3
      let d = ""
      for (let i = wave.steps - 1; i >= 0; i--) {
        const y = wave.base + dy + (i % 2 === 0 ? -k : k)
        d += " C " + (i * h + h * 0.5756) + " " + y + " " + (i * h + h * 0.4244) + " " + y + " " + (i * h) + " " + (wave.base + dy)
      }
      return d
    }

    function band(t) {
      return wave.forward(-t / 2) + " L " + wave.reach + " " + (wave.base + t / 2) + wave.backward(t / 2) + " Z"
    }

    readonly property string bodyPath: wave.forward(0) + " L " + wave.reach + " " + wave.height + " L 0 " + wave.height + " Z"
    readonly property string linePath: wave.band(wave.thick)
    readonly property string glowPath: wave.band(wave.glowThick)

    anchors.bottom: parent.bottom
    anchors.bottomMargin: -wave.lift
    width: wave.reach
    transform: Translate { id: bob }
    layer.enabled: true
    layer.smooth: true
    layer.samples: 4

    NumberAnimation on x {
      from: wave.reverse ? -wave.period : 0
      to: wave.reverse ? 0 : -wave.period
      duration: wave.duration
      loops: Animation.Infinite
      running: wave.moving
    }

    SequentialAnimation {
      running: wave.moving
      loops: Animation.Infinite
      NumberAnimation { target: bob; property: "y"; from: -wave.lift; to: wave.lift; duration: wave.bobDuration; easing.type: Easing.InOutSine }
      NumberAnimation { target: bob; property: "y"; from: wave.lift; to: -wave.lift; duration: wave.bobDuration; easing.type: Easing.InOutSine }
    }

    ShapePath {
      strokeColor: "transparent"
      fillGradient: LinearGradient {
        x1: 0
        y1: wave.base - wave.amp
        x2: 0
        y2: wave.height
        GradientStop { position: 0.0; color: wave.tone(wave.tintFrom, wave.fillTop) }
        GradientStop { position: 1.0; color: wave.tone(wave.tintTo, wave.fillBottom) }
      }
      PathSvg { path: wave.bodyPath }
    }

    ShapePath {
      strokeColor: "transparent"
      fillGradient: LinearGradient {
        x1: 0
        y1: 0
        x2: wave.reach
        y2: 0
        GradientStop { position: Math.min(1, 0 * wave.half / wave.reach); color: wave.tone(wave.tintFrom, wave.glowAlpha) }
        GradientStop { position: Math.min(1, 1 * wave.half / wave.reach); color: wave.tone(wave.tintTo, wave.glowAlpha) }
        GradientStop { position: Math.min(1, 2 * wave.half / wave.reach); color: wave.tone(wave.tintFrom, wave.glowAlpha) }
        GradientStop { position: Math.min(1, 3 * wave.half / wave.reach); color: wave.tone(wave.tintTo, wave.glowAlpha) }
        GradientStop { position: Math.min(1, 4 * wave.half / wave.reach); color: wave.tone(wave.tintFrom, wave.glowAlpha) }
        GradientStop { position: Math.min(1, 5 * wave.half / wave.reach); color: wave.tone(wave.tintTo, wave.glowAlpha) }
        GradientStop { position: Math.min(1, 6 * wave.half / wave.reach); color: wave.tone(wave.tintFrom, wave.glowAlpha) }
        GradientStop { position: Math.min(1, 7 * wave.half / wave.reach); color: wave.tone(wave.tintTo, wave.glowAlpha) }
        GradientStop { position: Math.min(1, 8 * wave.half / wave.reach); color: wave.tone(wave.tintFrom, wave.glowAlpha) }
      }
      PathSvg { path: wave.glowPath }
    }

    ShapePath {
      strokeColor: "transparent"
      fillGradient: LinearGradient {
        x1: 0
        y1: 0
        x2: wave.reach
        y2: 0
        GradientStop { position: Math.min(1, 0 * wave.half / wave.reach); color: wave.tone(wave.tintFrom, wave.lineAlpha) }
        GradientStop { position: Math.min(1, 1 * wave.half / wave.reach); color: wave.tone(wave.tintTo, wave.lineAlpha) }
        GradientStop { position: Math.min(1, 2 * wave.half / wave.reach); color: wave.tone(wave.tintFrom, wave.lineAlpha) }
        GradientStop { position: Math.min(1, 3 * wave.half / wave.reach); color: wave.tone(wave.tintTo, wave.lineAlpha) }
        GradientStop { position: Math.min(1, 4 * wave.half / wave.reach); color: wave.tone(wave.tintFrom, wave.lineAlpha) }
        GradientStop { position: Math.min(1, 5 * wave.half / wave.reach); color: wave.tone(wave.tintTo, wave.lineAlpha) }
        GradientStop { position: Math.min(1, 6 * wave.half / wave.reach); color: wave.tone(wave.tintFrom, wave.lineAlpha) }
        GradientStop { position: Math.min(1, 7 * wave.half / wave.reach); color: wave.tone(wave.tintTo, wave.lineAlpha) }
        GradientStop { position: Math.min(1, 8 * wave.half / wave.reach); color: wave.tone(wave.tintFrom, wave.lineAlpha) }
      }
      PathSvg { path: wave.linePath }
    }
  }

  Wave {
    height: root.height + lift * 2
    span: root.width + period
    period: root.width * 1.5
    amp: 90 * root.u
    base: 190 * root.u
    thick: 1.6 * root.u
    glowThick: 12 * root.u
    duration: 30000
    lift: 9 * root.u
    bobDuration: 9000
    colorA: root.tintA
    colorB: root.tintB
    lineAlpha: 0.7
    glowAlpha: 0.16
    fillTop: 0.22
    fillBottom: 0.04
    moving: root.moving
  }

  Wave {
    height: root.height + lift * 2
    span: root.width + period
    period: root.width * 0.9
    amp: 55 * root.u
    base: 225 * root.u
    thick: 1.5 * root.u
    glowThick: 10 * root.u
    duration: 22000
    lift: 9 * root.u
    bobDuration: 7000
    reverse: true
    flip: true
    colorA: root.tintA
    colorB: root.tintB
    lineAlpha: 0.8
    glowAlpha: 0.2
    fillTop: 0.26
    fillBottom: 0.08
    moving: root.moving
  }

  Wave {
    height: root.height + lift * 2
    span: root.width + period
    period: root.width * 1.15
    amp: 36 * root.u
    base: 250 * root.u
    thick: 1.7 * root.u
    glowThick: 10 * root.u
    duration: 26000
    lift: 9 * root.u
    bobDuration: 11000
    colorA: root.tintA
    colorB: root.tintB
    lineAlpha: 0.9
    glowAlpha: 0.22
    fillTop: 0.32
    fillBottom: 0.14
    moving: root.moving
  }

  Wave {
    height: root.height + lift * 2
    span: root.width + period
    period: root.width * 0.62
    amp: 20 * root.u
    base: 272 * root.u
    thick: 1.8 * root.u
    glowThick: 9 * root.u
    duration: 18000
    lift: 9 * root.u
    bobDuration: 8000
    reverse: true
    flip: true
    colorA: root.tintA
    colorB: root.tintB
    lineAlpha: 0.95
    glowAlpha: 0.24
    fillTop: 0.4
    fillBottom: 0.24
    moving: root.moving
  }
}
