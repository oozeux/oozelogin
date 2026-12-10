import QtQuick
import "../Core"

Item {
  id: root

  property Item target: parent
  property real u: 1
  property bool active: Config.v.coreMelt
  property bool reform: true
  property int restMs: 700
  readonly property bool running: melt.running || pause.running || grow.running || wob.running

  property Scale squash: Scale {
    origin.x: root.target ? root.target.width / 2 : 0
    origin.y: 0
  }
  property Translate drop: Translate {}

  function run() {
    if (!root.active || !root.target || root.running) return
    melt.restart()
  }

  function wobble() {
    if (!root.active || !root.target || root.running) return
    wob.restart()
  }

  Component.onCompleted: if (root.target) root.target.transform = [root.squash, root.drop]

  SequentialAnimation {
    id: melt
    ParallelAnimation {
      NumberAnimation { target: root.squash; property: "yScale"; to: 0.82; duration: 140; easing.type: Easing.OutQuad }
      NumberAnimation { target: root.squash; property: "xScale"; to: 1.1; duration: 140; easing.type: Easing.OutQuad }
    }
    ParallelAnimation {
      NumberAnimation { target: root.squash; property: "yScale"; to: 2.6; duration: 680; easing.type: Easing.InQuad }
      NumberAnimation { target: root.squash; property: "xScale"; to: 0.3; duration: 680; easing.type: Easing.InQuad }
      NumberAnimation { target: root.drop; property: "y"; to: 70 * root.u; duration: 680; easing.type: Easing.InQuad }
      NumberAnimation { target: root.target; property: "opacity"; to: 0; duration: 680; easing.type: Easing.InQuad }
    }
    onFinished: if (root.reform) pause.restart()
  }

  Timer {
    id: pause
    interval: root.restMs
    onTriggered: {
      root.drop.y = 0
      root.squash.xScale = 1.5
      root.squash.yScale = 0.15
      grow.restart()
    }
  }

  ParallelAnimation {
    id: grow
    NumberAnimation { target: root.squash; property: "yScale"; to: 1; duration: 460; easing.type: Easing.OutBack; easing.overshoot: 2.2 }
    NumberAnimation { target: root.squash; property: "xScale"; to: 1; duration: 460; easing.type: Easing.OutBack; easing.overshoot: 2.2 }
    NumberAnimation { target: root.target; property: "opacity"; to: 1; duration: 260 }
  }

  SequentialAnimation {
    id: wob
    ParallelAnimation {
      NumberAnimation { target: root.squash; property: "yScale"; to: 0.78; duration: 90 }
      NumberAnimation { target: root.squash; property: "xScale"; to: 1.16; duration: 90 }
    }
    ParallelAnimation {
      NumberAnimation { target: root.squash; property: "yScale"; to: 1; duration: 520; easing.type: Easing.OutElastic }
      NumberAnimation { target: root.squash; property: "xScale"; to: 1; duration: 520; easing.type: Easing.OutElastic }
    }
  }
}
