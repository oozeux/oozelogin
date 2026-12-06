import Quickshell
import QtQuick
import "../Core"
import "../Ui"

Item {
  id: root

  property real u: 1
  property Item backdrop: null
  property string menu: ""

  readonly property real topInset: Config.v.showTopBar ? topBar.height : 0
  readonly property real fieldW: 500 * root.u
  readonly property real fieldH: 66 * root.u
  readonly property real statusH: 30 * root.u
  readonly property real pillsH: 44 * root.u
  readonly property real ringSpan: 164 * root.u
  readonly property real identOffset: root.ringSpan + 31 * root.u
  readonly property real chipsH: chips.visible ? chips.implicitHeight + 14 * root.u : 0
  readonly property real visibleH: 11 * root.u + root.identOffset + ident.height + 14 * root.u + root.fieldH + 4 * root.u + root.statusH + 2 * root.u + root.pillsH + root.chipsH
  readonly property real wantTop: (root.height - root.visibleH) / 2 + root.height * 0.03
  readonly property real maxTop: root.height - 250 * root.u - root.visibleH
  readonly property real ringTop: Math.max(root.topInset + 28 * root.u, Math.min(root.wantTop, root.maxTop))

  function focusInput() { pw.focusInput() }
  function dismiss() { root.menu = "" }
  function toggleMenu(name) { root.menu = root.menu === name ? "" : name }

  SystemClock {
    id: tick
    precision: SystemClock.Minutes
  }

  AuroraLights {
    anchors.fill: parent
    u: root.u
  }

  AuroraWaves {
    anchors.left: parent.left
    anchors.right: parent.right
    anchors.bottom: parent.bottom
    u: root.u
  }

  TopBar {
    id: topBar
    flat: true
    showRight: false
    visible: Config.v.showTopBar
    anchors.top: parent.top
    anchors.left: parent.left
    anchors.right: parent.right
    u: root.u
  }

  AuroraClock {
    visible: Config.v.showClock
    u: root.u
    x: 64 * root.u
    y: Math.max(40 * root.u, root.topInset + 6 * root.u)
  }

  Row {
    visible: Config.v.showPower
    anchors.top: parent.top
    anchors.right: parent.right
    anchors.topMargin: 24 * root.u
    anchors.rightMargin: 40 * root.u
    spacing: 12 * root.u

    PowerButton {
      u: root.u
      kind: "suspend"
      tipBelow: true
    }
    PowerButton {
      u: root.u
      kind: "restart"
      tipBelow: true
    }
    PowerButton {
      u: root.u
      kind: "shutdown"
      tipBelow: true
    }
  }

  AuroraAvatar {
    id: avatar
    u: root.u
    x: (root.width - width) / 2
    y: root.ringTop - (avatar.height - root.ringSpan) / 2
  }

  Column {
    id: ident
    width: 520 * root.u
    x: (root.width - width) / 2
    y: root.ringTop + root.identOffset
    spacing: 6 * root.u

    Item {
      visible: Config.v.showGreeting
      width: ident.width
      height: 18 * root.u

      Row {
        anchors.centerIn: parent
        spacing: 16 * root.u

        Rectangle {
          anchors.verticalCenter: parent.verticalCenter
          width: 44 * root.u
          height: 1
          gradient: Gradient {
            orientation: Gradient.Horizontal
            GradientStop { position: 0.0; color: Qt.rgba(Config.primary.r, Config.primary.g, Config.primary.b, 0) }
            GradientStop { position: 1.0; color: Qt.rgba(Config.primary.r, Config.primary.g, Config.primary.b, 0.6) }
          }
        }

        Label {
          anchors.verticalCenter: parent.verticalCenter
          text: Strings.greeting(tick.date.getHours()).toUpperCase()
          font.pixelSize: 12 * root.u
          font.weight: Font.DemiBold
          font.letterSpacing: 4 * root.u
          color: Qt.tint(Config.text, Qt.rgba(Config.primary.r, Config.primary.g, Config.primary.b, 0.55))
        }

        Rectangle {
          anchors.verticalCenter: parent.verticalCenter
          width: 44 * root.u
          height: 1
          gradient: Gradient {
            orientation: Gradient.Horizontal
            GradientStop { position: 0.0; color: Qt.rgba(Config.primary.r, Config.primary.g, Config.primary.b, 0.6) }
            GradientStop { position: 1.0; color: Qt.rgba(Config.primary.r, Config.primary.g, Config.primary.b, 0) }
          }
        }
      }
    }

    Label {
      width: ident.width
      horizontalAlignment: Text.AlignHCenter
      text: Auth.shownName
      font.pixelSize: 32 * root.u
      font.weight: Font.Light
      font.letterSpacing: 1.5 * root.u
      color: Qt.tint(Config.text, Qt.rgba(Config.primary.r, Config.primary.g, Config.primary.b, 0.3))
      layer.enabled: true
      layer.effect: ShadowFx {}
    }
  }

  Glass {
    id: fieldGlass
    backdrop: root.backdrop
    radius: height / 2
    alpha: 0.28
    width: root.fieldW
    height: root.fieldH
    x: (root.width - width) / 2
    y: ident.y + ident.height + 14 * root.u

    PasswordField {
      id: pw
      anchors.fill: parent
      u: root.u
      fillAlpha: 0.10
      restBorder: Qt.rgba(Config.primary.r, Config.primary.g, Config.primary.b, 0.5)
    }
  }

  StatusLine {
    id: status
    width: root.fieldW
    height: root.statusH
    x: (root.width - width) / 2
    y: fieldGlass.y + fieldGlass.height + 4 * root.u
    u: root.u
  }

  ControlBar {
    id: pills
    u: root.u
    withPower: false
    up: false
    menu: root.menu
    x: (root.width - implicitWidth) / 2
    y: status.y + status.height + 2 * root.u
    onMenuToggled: name => root.toggleMenu(name)
  }

  UserChips {
    id: chips
    u: root.u
    x: (root.width - implicitWidth) / 2
    y: pills.y + root.pillsH + 14 * root.u
  }

  Tagline {
    id: tagline
    u: root.u
    anchors.horizontalCenter: parent.horizontalCenter
    anchors.bottom: parent.bottom
    anchors.bottomMargin: 176 * root.u
  }

  Row {
    visible: Config.v.showFooter && Config.v.footerBrand !== ""
    anchors.left: parent.left
    anchors.bottom: parent.bottom
    anchors.leftMargin: 36 * root.u
    anchors.bottomMargin: 176 * root.u
    spacing: 10 * root.u

    Icon {
      glyph: Glyph.leaf
      color: Config.primary
      font.pixelSize: 26 * root.u
    }
    Label {
      anchors.verticalCenter: parent.verticalCenter
      text: Config.v.footerBrand
      font.pixelSize: 18 * root.u
      font.weight: Font.Medium
      color: Qt.tint(Config.text, Qt.rgba(Config.primary.r, Config.primary.g, Config.primary.b, 0.3))
    }
  }

  Dots {
    u: root.u
    anchors.right: parent.right
    anchors.bottom: parent.bottom
    anchors.rightMargin: 40 * root.u
    anchors.bottomMargin: 176 * root.u
  }
}
