import QtQuick
import QtQuick.Layouts

Item {
    id: root

    property var spec: ({})
    property var theme: null
    property var settings: null
    property var props: (spec && spec.props) ? spec.props : ({})
    property var childrenData: (spec && spec.children) ? spec.children : []

    implicitWidth: loader.item ? loader.item.implicitWidth : 0
    implicitHeight: loader.item ? loader.item.implicitHeight : 0

    function colorOr(value, fallback) {
        return typeof value === "string" && value !== "" ? value : fallback
    }

    function numberOr(value, fallback) {
        return typeof value === "number" ? value : fallback
    }

    function boolOr(value, fallback) {
        return typeof value === "boolean" ? value : fallback
    }

    function stringOr(value, fallback) {
        return typeof value === "string" ? value : fallback
    }

    function emitAction() {
        var actionId = stringOr(root.props.actionId, "")
        if (!settings || actionId === "")
            return

        settings.lastActionId = actionId
        settings.lastActionPayloadJson = JSON.stringify(root.props.payload || {})
        settings.lastUpdated = new Date().toISOString()
    }

    Loader {
        id: loader
        anchors.fill: parent
        sourceComponent: {
            switch ((root.spec && root.spec.type) || "column") {
            case "column":
                return columnComponent
            case "row":
                return rowComponent
            case "surfaceCard":
                return surfaceCardComponent
            case "detailCard":
                return detailCardComponent
            case "detailRow":
                return detailRowComponent
            case "text":
                return textComponent
            case "headline":
                return headlineComponent
            case "infoBadge":
                return badgeComponent
            case "actionButton":
                return actionButtonComponent
            case "searchField":
                return searchFieldComponent
            case "resultTile":
                return resultTileComponent
            case "divider":
                return dividerComponent
            case "spacer":
                return spacerComponent
            default:
                return unknownComponent
            }
        }
    }

    Component {
        id: columnComponent

        Column {
            width: root.width
            spacing: root.numberOr(root.props.spacing, 12)

            Repeater {
                model: root.childrenData

                delegate: DynamicNode {
                    width: parent.width
                    theme: root.theme
                    settings: root.settings
                    spec: modelData
                }
            }
        }
    }

    Component {
        id: rowComponent

        Row {
            spacing: root.numberOr(root.props.spacing, 12)

            Repeater {
                model: root.childrenData

                delegate: DynamicNode {
                    theme: root.theme
                    settings: root.settings
                    spec: modelData
                }
            }
        }
    }

    Component {
        id: surfaceCardComponent

        Rectangle {
            width: root.width
            color: root.colorOr(root.props.background, root.theme ? root.theme.surfaceLeft : "#19212b")
            radius: root.numberOr(root.props.radius, 16)
            border.width: 1
            border.color: root.colorOr(root.props.borderColor, root.theme ? root.theme.borderStrong : "#2a3948")
            implicitHeight: cardColumn.implicitHeight + (padding * 2)

            property int padding: root.numberOr(root.props.padding, 16)

            Column {
                id: cardColumn
                x: parent.padding
                y: parent.padding
                width: parent.width - (parent.padding * 2)
                spacing: root.numberOr(root.props.spacing, 10)

                Repeater {
                    model: root.childrenData

                    delegate: DynamicNode {
                        width: parent.width
                        theme: root.theme
                        settings: root.settings
                        spec: modelData
                    }
                }
            }
        }
    }

    Component {
        id: detailCardComponent

        DetailCard {
            width: root.width
            title: root.stringOr(root.props.title, "")
            theme: root.theme
            contentMargin: root.numberOr(root.props.padding, 16)

            Repeater {
                model: root.childrenData

                delegate: DynamicNode {
                    width: parent.width
                    theme: root.theme
                    settings: root.settings
                    spec: modelData
                }
            }
        }
    }

    Component {
        id: detailRowComponent

        DetailRow {
            width: root.width
            label: root.stringOr(root.props.label, "")
            value: root.stringOr(root.props.value, "")
            theme: root.theme
        }
    }

    Component {
        id: textComponent

        Text {
            width: root.width > 0 ? root.width : implicitWidth
            text: root.props.text || ""
            color: root.colorOr(root.props.color, root.theme ? root.theme.textPrimary : "#d8e0ea")
            font.pixelSize: root.numberOr(root.props.size, 14)
            wrapMode: Text.Wrap
        }
    }

    Component {
        id: headlineComponent

        Text {
            width: root.width > 0 ? root.width : implicitWidth
            text: root.props.text || ""
            color: root.colorOr(root.props.color, root.theme ? root.theme.textPrimary : "#f5f7fb")
            font.pixelSize: root.numberOr(root.props.size, 24)
            font.weight: Font.DemiBold
            wrapMode: Text.Wrap
        }
    }

    Component {
        id: badgeComponent

        Rectangle {
            color: root.colorOr(root.props.background, root.theme ? root.theme.surfaceRaised : "#24303d")
            radius: root.numberOr(root.props.radius, 999)
            implicitWidth: badgeText.implicitWidth + 22
            implicitHeight: badgeText.implicitHeight + 10

            Text {
                id: badgeText
                anchors.centerIn: parent
                text: root.props.text || ""
                color: root.colorOr(root.props.color, root.theme ? root.theme.textPrimary : "#dce6f2")
                font.pixelSize: root.numberOr(root.props.size, 12)
            }
        }
    }

    Component {
        id: actionButtonComponent

        ActionButton {
            text: root.stringOr(root.props.text, "Action")
            theme: root.theme
            width: root.numberOr(root.props.width, implicitWidth)
            onClicked: root.emitAction()
        }
    }

    Component {
        id: searchFieldComponent

        SearchField {
            width: root.width
            theme: root.theme
            text: root.stringOr(root.props.text, "")
            placeholderText: root.stringOr(root.props.placeholderText, "Search...")
            focused: root.boolOr(root.props.focused, false)
        }
    }

    Component {
        id: resultTileComponent

        ResultTile {
            width: root.width
            theme: root.theme
            title: root.stringOr(root.props.title, "")
            subtitle: root.stringOr(root.props.subtitle, "")
            meta: root.stringOr(root.props.meta, "")
            current: root.boolOr(root.props.current, false)
            onClicked: root.emitAction()
        }
    }

    Component {
        id: dividerComponent

        Rectangle {
            width: root.width
            height: Math.max(1, root.numberOr(root.props.thickness, 1))
            color: root.colorOr(root.props.color, root.theme ? root.theme.borderStrong : "#2a3948")
        }
    }

    Component {
        id: spacerComponent

        Item {
            width: root.numberOr(root.props.width, 1)
            height: root.numberOr(root.props.height, 1)
            implicitWidth: width
            implicitHeight: height
        }
    }

    Component {
        id: unknownComponent

        Rectangle {
            width: root.width
            color: "#3a1f28"
            radius: 12
            border.width: 1
            border.color: "#8a3b58"
            implicitHeight: unknownText.implicitHeight + 18

            Text {
                id: unknownText
                anchors.fill: parent
                anchors.margins: 9
                text: "Unknown component type: " + ((root.spec && root.spec.type) || "<missing>")
                color: "#ffd6df"
                wrapMode: Text.Wrap
                font.pixelSize: 13
            }
        }
    }
}
