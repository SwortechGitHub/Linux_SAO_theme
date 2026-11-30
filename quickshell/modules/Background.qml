import QtQuick
import Quickshell
import Quickshell.Wayland
import "../services"

PanelWindow {
    id: root

    // Cover the whole screen
    anchors {
        top: true
        bottom: true
        left: true
        right: true
    }

    // Don't reserve space, sit behind everything
    exclusionMode: ExclusionMode.Ignore
    WlrLayershell.layer: WlrLayer.Background
    WlrLayershell.namespace: "wallpaper"
    color: "transparent"

    Image {
        anchors.fill: parent
        source: "file://" + Quickshell.env("HOME") + "/Images/Wallpaper/" + Theme.wallpaper
        fillMode: Image.PreserveAspectCrop
        asynchronous: true
        cache: false

        // Avoid decoding at full resolution if it's huge
        sourceSize: Qt.size(root.width, root.height)
    }
}