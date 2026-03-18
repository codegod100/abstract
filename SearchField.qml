import QtQuick

Rectangle {
    id: control

    property var theme
    property string text: ""
    property string placeholderText: "Search..."
    property bool focused: false

    implicitHeight: 48
    radius: 14
    color: theme ? theme.surfaceRaised : "#24303d"
    border.width: 1
    border.color: focused
        ? (theme ? theme.accentPrimary : "#5b9cff")
        : (theme ? theme.borderStrong : "#2a3948")

    Text {
        anchors.left: parent.left
        anchors.leftMargin: 16
        anchors.verticalCenter: parent.verticalCenter
        text: control.text === "" ? control.placeholderText : control.text
        color: control.text === ""
            ? (theme ? theme.textSecondary : "#90a0b3")
            : (theme ? theme.textPrimary : "#f5f7fb")
        font.pixelSize: 15
    }
}
