//Big vertical navigation bar with horizontal dropdowns and menubar
import Quickshell
import Quickshell.Io
import QtQuick
import QtQuick.VectorImage
import Quickshell.Wayland
import "../components"
import "../services"

Scope{
    PanelWindow {
        id: root
        visible: false

        color: '#45000000'
        mask: Region {
            item: list
            Region {item: mainMenu}
            Region {item: panel}
            Region {item: subMenus}
            }
        anchors { top: true; bottom: true; left: true; right: true }
        WlrLayershell.namespace: "Nav"
        WlrLayershell.layer: WlrLayer.Top 

        Rectangle {
            id: list
            anchors.centerIn: parent
            color: "transparent"

            readonly property var menus: Menu.menus
            readonly property int count: menus.length

            readonly property real endStep: Theme.navItemSize + Theme.itemSpacing
            property real step: endStep

            readonly property int itemHeight: Theme.navItemSize

            property real scroll: 0
            property real position: scroll

            readonly property int selected:
                count > 0 ? ((Math.round(scroll) % count) + count) % count : 0
            readonly property var currentItems:
                (menus[selected] && menus[selected].items) ? menus[selected].items : []

            implicitHeight: count * endStep - Theme.itemSpacing
            width: Theme.navItemSize

            //Animations
            NumberAnimation {
                id: openAnim
                target: list
                property: "step"
                from: 0
                to: list.endStep
                duration: Theme.openSpeed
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

            function offsetOf(i) {
                if (count === 0) return 0
                return ((i - position) % count + count) % count
            }

            Row {
                x: -(panel.width + spacing)
                spacing: 30


                Rectangle {
                    id: panel

                    height: 400
                    width: 300
                    color: "red"
                }

                Item {
                    id: mainMenu
                    width: list.itemHeight
                    height: childrenRect.height

                    WheelHandler {
                        target: list
                        orientation: Qt.Vertical
                        property: "scroll"
                        rotationScale: -1 / 15
                        acceptedDevices: PointerDevice.Mouse | PointerDevice.TouchPad
                        onActiveChanged: if (!active) list.scroll = Math.round(list.scroll)
                    }

                    Repeater {
                        model: list.menus

                        VectorImage {
                            required property int index
                            required property var modelData
                            readonly property real d: list.offsetOf(index)

                            width: list.width
                            height: list.itemHeight
                            y: d * list.step
                            z: -Math.abs(d)
                            
                            preferredRendererType: VectorImage.CurveRenderer
                            fillMode: VectorImage.PreserveAspectFit
                            source: "../images/" + modelData.icon + (Math.abs(d) < 0.5 ? "_on.svg" : ".svg")

                            //Extra QoL
                            TapHandler {
                                onTapped: list.scroll = Math.round(list.position + d)
                            }
                        }
                    }
                }

                Row {
                    id: subMenus
                    height: 300
                    width: 200*2
                    spacing: 30
                    SubMenu{
                        items: list.currentItems.map(i => i.label)
                    }

                    SubMenu{
                        items: ["1","2","3"]
                    }
                }
            }
        }
    }
    IpcHandler {
        target: "Navigation"

        function toggle(): void {
            root.visible = !root.visible
        }
    }
}