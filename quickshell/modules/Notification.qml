import Quickshell
import Quickshell.Wayland
import Quickshell.Services.Notifications
import QtQuick
import "../services"
import "../components"

//systemctl --user disable --now dunst
//systemctl --user mask dunst

Scope {
    NotificationServer {
        id: notifServer
        bodySupported: true
        imageSupported: true
        onNotification: n => { n.tracked = true }
    }

    Variants {
        model: notifServer.trackedNotifications.values

        PanelWindow {
            id: win
            required property var modelData   // Notification data

            color: "transparent"
            anchors { top: true; bottom: true; left: true; right: true }
            exclusionMode: ExclusionMode.Ignore
            WlrLayershell.layer: WlrLayer.Overlay
            WlrLayershell.namespace: "notifications"

            // Only the card takes input, the rest of the screen stays click-through
            mask: Region { item: card }

            // Position in the stack, used for the initial placement only
            readonly property int slot: Math.max(0, notifServer.trackedNotifications.values.indexOf(modelData))

            Item {
                id: card
                width: 320
                height: 200

                // Becomes true once you drag it; after that the card stays where you put it
                property bool placed: false

                // Starting position: top-right, stacked by slot. Stops applying after the first drag
                Binding {
                    target: card; property: "x"
                    value: win.width - card.width - 12
                    when: !card.placed
                    restoreMode: Binding.RestoreNone
                }
                Binding {
                    target: card; property: "y"
                    value: 12 + win.slot * (card.height + 8)
                    when: !card.placed
                    restoreMode: Binding.RestoreNone
                }

                Timer {
                    id: expireTimer
                    running: true
                    interval: win.modelData.expireTimeout > 0
                              ? win.modelData.expireTimeout * 1000
                              : 5000
                    onTriggered: win.modelData.expire()
                }

                HBF {
                    title: win.modelData.summary !== ""
                           ? win.modelData.summary
                           : (win.modelData.appName || "Notification")

                    Text {
                        width: parent.width
                        height: parent.height
                        verticalAlignment: Text.AlignVCenter
                        horizontalAlignment: Text.AlignHCenter
                        wrapMode: Text.Wrap
                        text: win.modelData.body
                        font: Theme.subFont
                        color: Theme.subTextColor
                    }
                }

                MouseArea {
                    anchors.fill: parent
                    hoverEnabled: true
                    drag.target: card
                    drag.onActiveChanged: if (drag.active) card.placed = true

                    // Pause the timeout while hovering or dragging
                    onEntered: expireTimer.stop()
                    onExited: expireTimer.restart()

                    onClicked: win.modelData.dismiss()
                }
            }
        }
    }
}