import QtQuick
import QtQuick.Layouts
import Quickshell
//Horizontal dropdown sits to the side
Rectangle {
    id: triggerButton
    width: 100
    height: 40
    color: "blue"

    TapHandler {
        onTapped: floatingDropdown.visible = !floatingDropdown.visible
    }
}

PopupWindow {
    id: floatingDropdown
    anchor.window: parent.id
    anchor.rect.x: triggerButton.x
    anchor.rect.y: triggerButton.y + triggerButton.height + 5
    width: 150
    height: 100
    visible: false

    Rectangle {
        anchors.fill: parent
        color: "#1a1b26"
        border.color: "#444"
    }
}