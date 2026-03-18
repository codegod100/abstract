import QtQuick

Rectangle {
    id: tile

    property var theme
    property string title: ""
    property string subtitle: ""
    property string meta: ""
    property bool current: false

    implicitHeight: content.implicitHeight + 24
    radius: 14
    color: current
        ? (theme ? Qt.darker(Qt.lighter(theme.surfaceRaised, 1.12), 1.08) : "#2f3f50")
        : mouseArea.containsMouse
            ? (theme ? Qt.lighter(theme.surfaceLeft, 1.08) : "#1d2732")
            : (theme ? theme.surfaceLeft : "#19212b")
    border.width: current ? 2 : 1
    border.color: current
        ? (theme ? theme.accentPrimary : "#5b9cff")
        : (theme ? theme.borderStrong : "#2a3948")

    signal clicked()

    Column {
        id: content
        anchors.fill: parent
        anchors.margins: 14
        spacing: 5

        Text {
            width: parent.width
            text: tile.title
            color: theme ? theme.textPrimary : "#f5f7fb"
            font.pixelSize: 16
            font.weight: Font.DemiBold
            wrapMode: Text.Wrap
        }

        Text {
            width: parent.width
            text: tile.subtitle
            color: theme ? theme.textPrimary : "#d8e0ea"
            font.pixelSize: 13
            wrapMode: Text.Wrap
            visible: text !== ""
        }

        Text {
            width: parent.width
            text: tile.meta
            color: theme ? theme.textSecondary : "#90a0b3"
            font.pixelSize: 12
            wrapMode: Text.Wrap
            visible: text !== ""
        }
    }

    MouseArea {
        id: mouseArea
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: tile.clicked()
    }
}
