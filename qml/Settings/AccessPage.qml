import QtQuick
import QtQuick.Layouts
import "../Core"
import "../Ui"

Page {
  readonly property var sessionModel: [{ value: "", label: Strings.t("defaultSessionAuto") }]
    .concat(Sys.sessions.map(s => ({ value: s.id, label: s.name })))

  Section {
    title: Strings.t("language")

    FormRow {
      label: Strings.t("language")
      last: true
      Choice {
        model: [
          { value: "auto", label: Strings.t("langAuto") },
          { value: "es", label: "Español" },
          { value: "en", label: "English" }
        ]
        current: Config.v.language
        onPicked: v => Config.set("language", v)
      }
    }
  }

  Section {
    title: Strings.t("remember")

    ToggleRow { label: Strings.t("rememberUser"); key: "rememberUser" }
    ToggleRow { label: Strings.t("rememberSession"); key: "rememberSession" }
    Item {
      Layout.fillWidth: true
      implicitHeight: sessionLabel.implicitHeight + sessionChoice.implicitHeight + 36

      Label {
        id: sessionLabel
        anchors.left: parent.left
        anchors.leftMargin: 16
        anchors.right: parent.right
        anchors.rightMargin: 16
        y: 14
        text: Strings.t("defaultSession")
        font.pixelSize: 15
      }

      ChoiceWrap {
        id: sessionChoice
        anchors.left: parent.left
        anchors.leftMargin: 16
        anchors.right: parent.right
        anchors.rightMargin: 16
        anchors.top: sessionLabel.bottom
        anchors.topMargin: 10
        model: sessionModel
        current: Config.v.defaultSession
        onPicked: v => Config.set("defaultSession", v)
      }
    }
  }
}
