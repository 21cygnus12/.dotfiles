import QtQuick
import QtQuick.Layouts
import Quickshell.Services.UPower

RowLayout {
    required property string fontFamily
    required property int fontSize
    required property string textColor

    Text {
        text: Math.round(UPower.displayDevice.percentage * 100) + "%"
        font.family: fontFamily
        font.pixelSize: fontSize
        color: textColor
    }
    Text {
        text: {
            if (!UPower.onBattery) return "\u{f0084}"
            const level = Math.round(UPower.displayDevice.percentage * 10)
            if (level === 0) return "\u{f008e}"
            // f007a is 10%, f007b is 20%, ... f0082 is 90%
            if (level < 10) return String.fromCodePoint(0xf0079 + level)
            return "\u{f0079}"
        }
        font.family: fontFamily
        font.pixelSize: fontSize
        color: textColor
    }
}
