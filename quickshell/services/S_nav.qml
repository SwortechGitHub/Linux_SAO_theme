pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
    id: root

    property alias appearance: adapter.appearance
    property alias menus: adapter.menus

    FileView {
        path: "../json/menu.json"
        watchChanges: true
        onFileChanged: reload()
        onAdapterUpdated: writeAdapter()
        onLoadFailed: error => {
            if (error === FileViewError.FileNotFound) writeAdapter()
        }

        adapter: JsonAdapter {
            id: adapter

            property JsonObject appearance: JsonObject {
                property string theme: "dark"
                property real opacity: 0.95
                property int radius: 12
            }

            property var menus: [
                {
                    id: "apps", label: "Apps", icon: "App",
                    items: [
                        { label: "Terminal", icon: "utilities-terminal" }
                    ]
                },
                {
                    id: "settings", label: "Settings", icon: "Config",
                    items: [
                        { label: "Wi-Fi" },
                        { label: "Appearance" },
                        { label: "Menus" }
                    ]
                },
                {
                    id: "localFiles", label: "Files", icon: "Folder",
                    items: [
                        { label: "Downloads", icon: "folder-download" }
                    ]
                },
                {
                    id: "internet", label: "Internet", icon: "Message",
                    items: [
                        { label: "Discord" },
                        { label: "Blip" },
                        { label: "Firefox" }
                    ]
                }
            ]
        }
    }
}