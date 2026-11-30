//subMenu
import QtQuick
import QtQuick.Layouts
import Quickshell
import QtQuick.Shapes
import "../services"

//SubMenu.qml
import QtQuick
import QtQuick.Shapes
import "../services"

Row {
    y: -Theme.itemSize
    property alias items: list.items


    Shape {
        id: arrow
        width: 30
        height: 40
        anchors.verticalCenter: parent.verticalCenter
        preferredRendererType: Shape.CurveRenderer

        ShapePath {
            strokeColor: "transparent"
            fillColor: "#F0A81A"

            startX: arrow.width; startY: 0                      // top right
            PathLine { x: 0;           y: arrow.height / 2 }    // tip, left middle
            PathLine { x: arrow.width; y: arrow.height }        // bottom right
        }
    }

    Item {                                      // was Column
        id: list
        width: 200
        height: visibleRows * endStep - spacing // always 3 rows tall

        property list<string> items
        readonly property int count: items.length
        readonly property int visibleRows: 3
        readonly property real rowHeight: 50
        readonly property real spacing: 10
        readonly property real endStep: rowHeight + spacing
        property real step: endStep

        property real scroll: 0
        property real position: scroll
        readonly property int selected:
            count > 0 ? ((Math.round(scroll) % count) + count) % count : 0

        Behavior on position {
            NumberAnimation { duration: 200; easing.type: Easing.OutCubic }
        }

        // signed offset: -1 above, 0 selected, +1 below
        function offsetOf(i) {
            if (count === 0) return 0
            const d = ((i - position) % count + count) % count
            return d > count / 2 ? d - count : d
        }

        NumberAnimation {
            id: openAnim
            target: list
            property: "step"
            from: 0
            to: list.endStep
            duration: 800
            easing.type: Easing.OutCubic
        }
        Behavior on position {
            NumberAnimation {
                duration: 200;
                easing.type: Easing.OutCubic
            }
            }
        Connections {
            target: root
            function onVisibleChanged() {
                if (root.visible) openAnim.restart()
            }
            }
        Component.onCompleted: openAnim.restart()

        WheelHandler {
            orientation: Qt.Vertical
            property: "scroll"
            rotationScale: -1 / 15
            acceptedDevices: PointerDevice.Mouse | PointerDevice.TouchPad
            onActiveChanged: if (!active) list.scroll = Math.round(list.scroll)
        }

        Repeater {
            model: list.items

            Rectangle {
                required property int index
                required property string modelData
                readonly property real d: list.offsetOf(index)

                width: list.width
                height: list.rowHeight
                y: (list.height - height) / 2 + d * list.step
                z: -Math.abs(d)

                // fully visible at |d| <= 1, gone at 1.5, where the wrap-around jump happens
                visible: Math.abs(d) < 1.5
                opacity: Math.max(0, Math.min(1, (1.5 - Math.abs(d)) * 2))

                color: Math.abs(d) < 0.5 ? "#F0A81A" : "#808080"

                Text {
                    anchors.verticalCenter: parent.verticalCenter
                    x: 16
                    text: parent.modelData
                    font.pixelSize: 20
                    font.bold: true
                    color: "white"
                }

                TapHandler {
                    onTapped: list.scroll = Math.round(list.position + d)
                }
            }
        }
    }
}