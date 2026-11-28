import QtQuick
import QtQuick.Layouts
import Quickshell

Column {
    id: root
    width: parent.width
    height: childrenRect.height

    property alias button: verticalButton.data
    // Make the dropdown container the default property alias
    default property alias dropdown: dropdownContent.data
    property bool value: false

    // The Button
    Rectangle {
        id: verticalButton
        width: root.width
        height: 40
        color: root.value?"#2a2e3d":'#787e8e'

        TapHandler {
            onTapped: {
                root.value = !root.value
                dropdownBox.visible = root.value
            }
        }
    }

    // The Dropdown Box wrapper
    Rectangle {
        id: dropdownBox
        width: root.width
        height: root.value ? 100 : 0
        color: "#1a1b26"
        visible: false
        clip: true
        
        Column {
            id: dropdownContent
            anchors.fill: parent
            anchors.margins: 5
            spacing: 5
        }
    }
}