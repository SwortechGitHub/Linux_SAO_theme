//Header, body and footer in panel

import QtQuick
import QtQuick.Layouts
import "../services"

Rectangle {
    id: root

    // slots
    property string title: "Title"
    default property alias body: bodySlot.data
    property alias footer: footerSlot.data

    anchors.fill: parent

    color: Theme.bgColor
    radius: Theme.radius
    border { color: Theme.borderColor; width: Theme.borderSize }

    ColumnLayout {
        id: layout
        anchors.fill: parent
        anchors.margins: Theme.containerPadding

        // --- Header ---
        Item {
            id: headerSlot
            Layout.fillWidth: true
            implicitHeight: Theme.containerFHeight

            Text {
                anchors.fill: parent
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                wrapMode: Text.Wrap
                text: root.title
                font: Theme.titleFont
                color: Theme.titleColor
            }
        }

        // --- Body with Gradient ---
        Rectangle {
            Layout.fillWidth: true
            Layout.fillHeight: true
            implicitHeight: Math.max(Theme.containerBHeight, bodySlot.childrenRect.height + (Theme.subItemSpacing * 2))

            gradient: Gradient {
                orientation: Gradient.Vertical
                GradientStop { position: 0.0; color: Theme.subGradient1 }
                GradientStop { position: Theme.subGradientstop1; color: Theme.subGradient2 }
                GradientStop { position: Theme.subGradientstop2; color: Theme.subGradient2 }
                GradientStop { position: 1.0; color: Theme.subGradient1 }
            }

            Item {
                id: bodySlot

                anchors.fill: parent
                anchors.margins: Theme.subItemSpacing
            }
        }

        // --- Footer ---
        Item {
            id: footerSlot

            Layout.fillWidth: true
            implicitHeight: Theme.containerFHeight
        }
    }
}