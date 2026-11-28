pragma Singleton
import Quickshell
import QtQuick

Singleton {
    id: root

    // raw value, for anything that wants to format it itself
    readonly property date date: clock.date

    // common preformatted strings
    readonly property string time: Qt.formatDateTime(clock.date, "hh:mm")
    readonly property string dateShort: Qt.formatDateTime(clock.date, "ddd d MMM")


    SystemClock {
        id: clock
        precision: SystemClock.Minutes
    }
}