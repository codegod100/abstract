import QtQuick

AppSurface {
    id: card

    property string title: ""
    property var theme
    default property alias cardContent: contentColumn.data

    backgroundColor: theme ? theme.surfaceLeft : "#19212b"
    outlineColor: theme ? theme.borderStrong : "#2a3948"
    contentMargin: 16
    implicitHeight: contentColumn.implicitHeight + (contentMargin * 2)

    Column {
        id: contentColumn
        width: parent.width
        spacing: 12

        Text {
            width: parent.width
            text: card.title
            color: theme ? theme.textPrimary : "#f5f7fb"
            font.pixelSize: 20
            font.weight: Font.DemiBold
            wrapMode: Text.Wrap
            visible: text !== ""
        }
    }
}
