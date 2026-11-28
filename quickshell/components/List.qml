import QtQuick
import "../services"

Item {
    id: root
    property list<string> items
    property real endStep: S_theme.itemSize + S_theme.itemSpacing
    property real step: endStep

    readonly property int itemHeight: S_theme.itemSize
    readonly property int count: items.length

    property real scroll: 1
    property real position: scroll
    Behavior on position {
        NumberAnimation {
            duration: 200;
            easing.type: Easing.OutCubic
        }
    }

    readonly property int selected:
        count > 0 ? ((Math.round(scroll) % count) + count) % count : 0

    implicitHeight: 3 * S_theme.itemSize + S_theme.itemSpacing
    width: parent.width
    clip: true

    NumberAnimation on step {
        from: 0; to: endStep
        duration: S_theme.openSpeed
        easing.type: Easing.InCubic
    }

    function offsetOf(i) {
        if (count === 0) return 0
        const d = ((i - position) % count + count) % count
        return d > count / 2 ? d - count : d
    }

    WheelHandler {
        orientation: Qt.Vertical
        property: "scroll"
        rotationScale: -1 / 15                 // ~1 item per notch; flip the sign to reverse
        acceptedDevices: PointerDevice.Mouse | PointerDevice.TouchPad
        onActiveChanged: if (!active) root.scroll = Math.round(root.scroll)
    }

    Repeater {
        model: root.items

        Rectangle {
            required property int index
            required property string modelData

            readonly property real d: root.offsetOf(index)

            width: root.width
            height: root.itemHeight
            y: (d + 1) * root.step
            visible: y > -height && y < root.height
            z: -Math.abs(d)
            color: Math.abs(d) < 0.5 ? "#2a2e3d" : "#787e8e"

            Rectangle {
                radius: 50
                anchors.verticalCenter: parent.verticalCenter
                height: parent.height - 10
                width: height
                color: "black"
            }

            Text {
                anchors.centerIn: parent
                text: modelData
                color: "#fff"
            }
            //Extra QoL
            TapHandler {
                onTapped: root.scroll = Math.round(root.position + d)
            }
        }
    }
}