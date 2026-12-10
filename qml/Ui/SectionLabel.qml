import QtQuick
import "../Core"

Label {
  property real u: 1

  font.pixelSize: 12 * u
  font.weight: Font.Medium
  font.letterSpacing: 1.4 * u
  font.capitalization: Font.AllUppercase
  color: Config.subtext
}
