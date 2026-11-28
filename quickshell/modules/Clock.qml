import Quickshell
import QtQuick
import Quickshell.Wayland
import "../services"

PanelWindow {
    anchors {bottom: true; right: true;}
    margins {right: 30; bottom: 20;}

    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.namespace: "clock"

    implicitWidth: clock.implicitWidth
    implicitHeight: 60
    color: "transparent"
    focusable: false
    aboveWindows: true
    mask: Region {}

    Text {
        id: clock
        anchors.centerIn: parent
        text: S_time.time

        font: S_theme.clockFont
        color: Qt.rgba(1, 1, 1, 0.6)
    }
}