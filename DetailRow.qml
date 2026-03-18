import QtQuick

Column {
    id: row

    property string label: ""
    property string value: ""
    property var theme

    width: parent ? parent.width : implicitWidth
    spacing: 4
    visible: value !== ""

    Text {
        width: parent.width
        text: row.label
        color: theme ? Qt.darker(theme.textSecondary, 1.3) : "#748296"
        font.pixelSize: 11
        font.capitalization: Font.AllUppercase
        font.letterSpacing: 0.6
        wrapMode: Text.Wrap
    }

    Text {
        width: parent.width
        text: row.value
        color: theme ? theme.textPrimary : "#f5f7fb"
        font.pixelSize: 14
        wrapMode: Text.Wrap
    }
}
