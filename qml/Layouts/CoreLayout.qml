import Quickshell
import QtQuick
import QtQuick.Layouts
import "../Core"
import "../Ui"

Item {
  id: root

  property real u: 1
  property Item backdrop: null
  property string menu: ""

  readonly property real pad: 32 * u
  readonly property real gap: 28 * u
  readonly property color line: Qt.rgba(Config.primary.r, Config.primary.g, Config.primary.b, 0.14)

  function focusInput() { pw.focusInput() }
  function dismiss() { root.menu = "" }
  function toggleMenu(name) { root.menu = root.menu === name ? "" : name }

  SystemClock {
    id: tick
    precision: SystemClock.Minutes
  }

  Glass {
    id: core
    backdrop: root.backdrop
    radius: Config.v.panelRadius * 1.4 * root.u
    rim: root.line
    width: Math.min(1180 * root.u, root.width - 80 * root.u)
    height: Math.min(680 * root.u, root.height - 140 * root.u)
    x: (root.width - width) / 2
    y: (root.height - height) / 2 - 20 * root.u
    z: root.menu !== "" ? 100 : 1

    ColumnLayout {
      anchors.fill: parent
      anchors.margins: root.pad
      spacing: 18 * root.u

      RowLayout {
        Layout.fillWidth: true
        Layout.fillHeight: true
        spacing: root.gap

        ColumnLayout {
          Layout.preferredWidth: 280 * root.u
          Layout.fillHeight: true
          spacing: 12 * root.u

          ClockBlock {
            Layout.fillWidth: true
            Layout.bottomMargin: 12 * root.u
            visible: Config.v.showClock
            u: root.u
            timeSize: 84
            dateSize: 16
          }

          InfoCell {
            Layout.fillWidth: true
            visible: Sys.hasBattery
            u: root.u
            glyph: Sys.charging ? Glyph.batteryCharging : (Sys.battery < 15 ? Glyph.batteryLow : Glyph.battery)
            title: Strings.t("cellBattery")
            value: Sys.battery + " %"
          }

          InfoCell {
            Layout.fillWidth: true
            u: root.u
            glyph: Glyph.monitor
            title: Strings.t("cellSessions")
            value: String(Sys.sessions.length)
          }

          InfoCell {
            Layout.fillWidth: true
            u: root.u
            glyph: Glyph.users
            title: Strings.t("cellUsers")
            value: String(Sys.users.length)
          }

          Item { Layout.fillHeight: true }
        }

        Rectangle {
          Layout.preferredWidth: 1
          Layout.fillHeight: true
          color: root.line
        }

        ColumnLayout {
          Layout.fillWidth: true
          Layout.fillHeight: true
          spacing: 0

          Item { Layout.fillHeight: true }

          AvatarHalo {
            Layout.alignment: Qt.AlignHCenter
            u: root.u
            size: 140
          }

          Label {
            Layout.alignment: Qt.AlignHCenter
            Layout.topMargin: 28 * root.u
            visible: Config.v.showGreeting
            text: Strings.greeting(tick.date.getHours())
            font.pixelSize: 15 * root.u
            color: Config.subtext
          }

          Label {
            Layout.alignment: Qt.AlignHCenter
            Layout.topMargin: 4 * root.u
            text: Auth.shownName
            font.pixelSize: 34 * root.u
            font.weight: Font.Medium
          }

          PasswordField {
            id: pw
            Layout.alignment: Qt.AlignHCenter
            Layout.topMargin: 18 * root.u
            Layout.preferredWidth: Math.min(460 * root.u, parent.width)
            Layout.preferredHeight: 58 * root.u
            u: root.u
            fillAlpha: 0.55
            restBorder: Qt.rgba(Config.primary.r, Config.primary.g, Config.primary.b, 0.3)
          }

          StatusLine {
            Layout.fillWidth: true
            Layout.topMargin: 6 * root.u
            Layout.preferredHeight: 32 * root.u
            u: root.u
          }

          UserChips {
            Layout.alignment: Qt.AlignHCenter
            Layout.topMargin: 8 * root.u
            u: root.u
          }

          Item { Layout.fillHeight: true }
        }

        Rectangle {
          Layout.preferredWidth: 1
          Layout.fillHeight: true
          color: root.line
        }

        ColumnLayout {
          Layout.preferredWidth: 250 * root.u
          Layout.fillHeight: true
          spacing: 10 * root.u

          SectionLabel {
            visible: Config.v.showSessionPanel
            u: root.u
            text: Strings.t("sectionSession")
          }

          SessionDrop {
            id: sessionDrop
            Layout.fillWidth: true
            visible: Config.v.showSessionPanel
            u: root.u
            block: true
            up: false
            popupAlign: "right"
            open: root.menu === "session"
            onToggled: {
              if (sessionDrop.open) sessionMelt.run()
              root.toggleMenu("session")
            }
            Melt { id: sessionMelt; u: root.u }
          }

          SectionLabel {
            Layout.topMargin: 10 * root.u
            visible: Config.v.showKeyboard
            u: root.u
            text: Strings.t("sectionKeyboard")
          }

          LanguageDrop {
            id: languageDrop
            Layout.fillWidth: true
            visible: Config.v.showKeyboard
            u: root.u
            block: true
            up: false
            popupAlign: "right"
            open: root.menu === "language"
            onToggled: {
              if (languageDrop.open) languageMelt.run()
              root.toggleMenu("language")
            }
            Melt { id: languageMelt; u: root.u }
          }

          SectionLabel {
            Layout.topMargin: 10 * root.u
            visible: Config.v.showPower
            u: root.u
            text: Strings.t("sectionPower")
          }

          RowLayout {
            visible: Config.v.showPower
            spacing: 12 * root.u

            Repeater {
              model: ["suspend", "restart", "shutdown"]

              PowerButton {
                id: power
                required property string modelData
                u: root.u
                kind: power.modelData
                danger: power.modelData === "shutdown"
                onTapped: {
                  if (!power.confirms || power.armed) powerMelt.run()
                  else powerMelt.wobble()
                }
                Melt { id: powerMelt; u: root.u }
              }
            }
          }

          Item { Layout.fillHeight: true }
        }
      }

      Rectangle {
        Layout.fillWidth: true
        Layout.preferredHeight: 1
        color: root.line
      }

      RowLayout {
        Layout.fillWidth: true
        spacing: 12 * root.u

        Icon {
          glyph: Glyph.leaf
          color: Config.primary
          font.pixelSize: 20 * root.u
        }

        Label {
          text: Config.v.brand + " · core"
          font.pixelSize: 14 * root.u
          color: Config.primary
        }

        Item { Layout.fillWidth: true }

        Label {
          visible: Config.v.coreMelt
          text: Strings.t("coreWarning")
          font.pixelSize: 13 * root.u
          color: Config.subtext
        }
      }
    }
  }

  Tagline {
    u: root.u
    anchors.horizontalCenter: parent.horizontalCenter
    anchors.bottom: parent.bottom
    anchors.bottomMargin: 28 * root.u
  }

  Dots {
    u: root.u
    anchors.left: parent.left
    anchors.bottom: parent.bottom
    anchors.leftMargin: 40 * root.u
    anchors.bottomMargin: 34 * root.u
  }
}
