import QtQuick
import QtQuick.Layouts
import Quickshell.Services.Pipewire

RowLayout {
    required property string fontFamily
    required property int fontSize
    required property string textColor

    property PwNode node: Pipewire.defaultAudioSink

    PwObjectTracker {
        objects: [ node ]
    }

    Text {
        text: Math.round((node?.audio?.volume ?? 0) * 100) + "%"
        font.family: fontFamily
        font.pixelSize: fontSize
        color: textColor
    }

    Text {
        text: {
            const volume = node?.audio?.volume ?? 0
            if (node?.audio?.muted) return "\u{f0581}"
            if (volume < 0.33) return "\u{f057f}"
            if (volume < 0.66) return "\u{f0580}"
            return "\u{f057e}"
        }
        font.family: fontFamily
        font.pixelSize: fontSize
        color: textColor
    }
}
