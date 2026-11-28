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

    color: S_theme.bgColor
    radius: S_theme.radius
    border { color: S_theme.borderColor; width: S_theme.borderSize }

    ColumnLayout {
        id: layout
        anchors.fill: parent
        anchors.margins: S_theme.containerPadding

        // --- Header ---
        Item {
            id: headerSlot
            Layout.fillWidth: true
            implicitHeight: S_theme.containerFHeight

            Text {
                anchors.fill: parent
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                wrapMode: Text.Wrap
                text: root.title
                font: S_theme.titleFont
                color: S_theme.titleColor
            }
        }

        // --- Body with Gradient ---
        Rectangle {
            Layout.fillWidth: true
            Layout.fillHeight: true
            implicitHeight: Math.max(S_theme.containerBHeight, bodySlot.childrenRect.height + (S_theme.subItemSpacing * 2))

            gradient: Gradient {
                orientation: Gradient.Vertical
                GradientStop { position: 0.0; color: S_theme.subGradient1 }
                GradientStop { position: S_theme.subGradientstop1; color: S_theme.subGradient2 }
                GradientStop { position: S_theme.subGradientstop2; color: S_theme.subGradient2 }
                GradientStop { position: 1.0; color: S_theme.subGradient1 }
            }

            Item {
                id: bodySlot

                anchors.fill: parent
                anchors.margins: S_theme.subItemSpacing
            }
        }

        // --- Footer ---
        Item {
            id: footerSlot

            Layout.fillWidth: true
            implicitHeight: S_theme.containerFHeight
        }
    }
}