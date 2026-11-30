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
  readonly property real fieldW: 440 * root.u
  readonly property real fieldH: 60 * root.u
  readonly property real statusH: 36 * root.u
  readonly property real chipsH: chips.visible ? chips.implicitHeight + 12 * root.u : 0
  readonly property real stackH: avatar.height + ident.height + 18 * root.u + root.fieldH + 6 * root.u + root.statusH + root.chipsH
  readonly property real stackTop: Math.max(root.topInset + 16 * root.u, (root.height - root.stackH) / 2 - 24 * root.u)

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

  Glass {
    id: clockCard
    visible: Config.v.showClock
    backdrop: root.backdrop
    radius: Config.v.panelRadius * 1.5 * root.u
    width: clockBox.implicitWidth
    height: clockBox.implicitHeight
    x: 36 * root.u
    y: root.topInset + 16 * root.u

    AuroraClock {
      id: clockBox
      u: root.u
    }
  }

  AuroraAvatar {
    id: avatar
    u: root.u
    x: (root.width - width) / 2
    y: root.stackTop
  }

  Column {
    id: ident
    width: 520 * root.u
    x: (root.width - width) / 2
    y: avatar.y + avatar.height - 8 * root.u
    spacing: 4 * root.u

    Label {
      visible: Config.v.showGreeting
      width: ident.width
      horizontalAlignment: Text.AlignHCenter
      text: Strings.greeting(tick.date.getHours()).toUpperCase()
      font.pixelSize: 12 * root.u
      font.weight: Font.DemiBold
      font.letterSpacing: 4 * root.u
      color: Qt.tint(Config.text, Qt.rgba(Config.primary.r, Config.primary.g, Config.primary.b, 0.55))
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
    y: ident.y + ident.height + 18 * root.u

    PasswordField {
      id: pw
      anchors.fill: parent
      u: root.u
      fillAlpha: 0.10
    }
  }

  StatusLine {
    id: status
    width: root.fieldW
    height: root.statusH
    x: (root.width - width) / 2
    y: fieldGlass.y + fieldGlass.height + 6 * root.u
    u: root.u
  }

  UserChips {
    id: chips
    u: root.u
    x: (root.width - implicitWidth) / 2
    y: status.y + status.height + 12 * root.u
  }

  Tagline {
    id: tagline
    u: root.u
    anchors.horizontalCenter: parent.horizontalCenter
    anchors.bottom: parent.bottom
    anchors.bottomMargin: 30 * root.u
  }

  Glass {
    id: dock
    visible: dockBar.hasAny
    backdrop: root.backdrop
    radius: height / 2
    alpha: 0.40
    width: dockBar.implicitWidth + 48 * root.u
    height: 64 * root.u
    x: (root.width - width) / 2
    y: (tagline.visible ? tagline.y : root.height - 30 * root.u) - 18 * root.u - height
    z: root.menu !== "" ? 100 : 2

    ControlBar {
      id: dockBar
      anchors.centerIn: parent
      u: root.u
      up: true
      menu: root.menu
      onMenuToggled: name => root.toggleMenu(name)
    }
  }

  Row {
    visible: Config.v.showFooter && Config.v.footerBrand !== ""
    anchors.left: parent.left
    anchors.bottom: parent.bottom
    anchors.leftMargin: 36 * root.u
    anchors.bottomMargin: 28 * root.u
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
    anchors.bottomMargin: 34 * root.u
  }
}
