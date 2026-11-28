pragma Singleton
import Quickshell
import QtQuick

Singleton {
    readonly property font textFont: Qt.font({
        family: "SAOUI",
        pixelSize: 20,
        weight: 300
    })
    readonly property font titleFont: Qt.font({
        family: "SAOUI",
        pixelSize: 20,
        weight: 800
    })
    readonly property font subFont: Qt.font({
        family: "SAOUI",
        pixelSize: 20,
        weight: 100
    })
    readonly property font clockFont: Qt.font({
        family: "SAOUI",
        pixelSize: 60,
        weight: 100
    })

    // Colors & Styling
    readonly property color textColor: "#626262"
    readonly property color titleColor: "#626262"
    readonly property color subTextColor: "#acacac"

    readonly property color bgColor: "#f8f2f2f2"
    readonly property color borderColor: "#adadad"
    readonly property int borderSize: 1
    readonly property int radius: 2
    readonly property int containerPadding: 3
    readonly property int containerBHeight: 120
    readonly property int containerFHeight: 45
    
    readonly property color subGradient1: "#c5c5c5"
    readonly property color subGradient2: "#d6d8d7"
    readonly property int subItemSpacing: 0
    readonly property double subGradientstop1: 0.1
    readonly property double subGradientstop2: 0.9

    //List
    readonly property int itemSize: 50
    readonly property int itemSpacing: 10
    readonly property int openSpeed: 500
        //nav
        readonly property int navItemSize: 75
}