import QtQuick

Rectangle {
    id: control

    property string text: ""
    property var theme
    property color backgroundColor: theme ? theme.surfaceRaised : "#24303d"
    property color hoverColor: theme ? Qt.lighter(theme.surfaceRaised, 1.08) : "#2d3b4b"
    property color pressedColor: theme ? Qt.darker(theme.surfaceRaised, 1.08) : "#1f2935"
    property color borderColor: theme ? theme.borderStrong : "#2a3948"
    property color textColor: theme ? theme.textPrimary : "#f5f7fb"

    signal clicked()

    implicitWidth: Math.max(120, buttonText.implicitWidth + 28)
    implicitHeight: buttonText.implicitHeight + 18
    radius: 12
    color: mouseArea.pressed ? pressedColor : mouseArea.containsMouse ? hoverColor : backgroundColor
    border.width: 1
    border.color: borderColor

    Text {
        id: buttonText
        anchors.centerIn: parent
        text: control.text
        color: control.textColor
        font.pixelSize: 14
        font.weight: Font.Medium
    }

    MouseArea {
        id: mouseArea
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: control.clicked()
    }
}
