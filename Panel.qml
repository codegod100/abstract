import QtQuick
import QtQuick.Layouts
import QtCore
import qs.Commons

Item {
    id: root

    property var pluginApi: null
    property var screen
    readonly property var geometryPlaceholder: panelGeometry
    readonly property bool allowAttach: true

    Palette {
        id: palette
    }

    property string fallbackSpecJson: JSON.stringify({
        "type": "column",
        "props": { "spacing": 14 },
        "children": [
            {
                "type": "detailCard",
                "props": { "padding": 18 },
                "children": [
                    { "type": "headline", "props": { "text": "Noctalia Dynamic UI" } },
                    { "type": "text", "props": { "text": "Send a JSON payload over plugin IPC to build an interface on demand." } },
                    { "type": "searchField", "props": { "placeholderText": "Search components, actions, or views..." } }
                ]
            },
            {
                "type": "row",
                "props": { "spacing": 10 },
                "children": [
                    { "type": "infoBadge", "props": { "text": "Safe schema" } },
                    { "type": "infoBadge", "props": { "text": "Recursive renderer" } },
                    { "type": "infoBadge", "props": { "text": "Runtime payloads" } }
                ]
            },
            {
                "type": "resultTile",
                "props": {
                    "title": "Reference-inspired components",
                    "subtitle": "Search fields, detail cards, result tiles, and action buttons map well to ad-hoc payload UIs.",
                    "meta": "Click actions can be routed by actionId."
                }
            }
        ]
    })

    Settings {
        id: pluginSettings
        category: "noctalia-dynamic-ui"
        property string panelTitle: "Dynamic UI"
        property string interfaceSpecJson: ""
        property string lastUpdated: ""
        property string lastActionId: ""
        property string lastActionPayloadJson: ""
    }

    function parseSpec(specJson) {
        if (typeof specJson !== "string" || specJson.trim() === "")
            return JSON.parse(fallbackSpecJson)

        try {
            return JSON.parse(specJson)
        } catch (error) {
            Logger.w("DynamicUI", "Failed to parse interface payload: " + error)
            return {
                "type": "detailCard",
                "props": { "padding": 18 },
                "children": [
                    { "type": "headline", "props": { "text": "Payload parse error" } },
                    { "type": "text", "props": { "text": String(error) } }
                ]
            }
        }
    }

    property var interfaceSpec: parseSpec(pluginSettings.interfaceSpecJson)

    anchors.fill: parent

    Item {
        id: panelGeometry
        anchors.fill: parent
    }

    Rectangle {
        anchors.fill: parent
        gradient: Gradient {
            GradientStop { position: 0.0; color: palette.backgroundElevated }
            GradientStop { position: 0.65; color: palette.surfaceRight }
            GradientStop { position: 1.0; color: palette.backgroundCanvas }
        }
        radius: 18
        border.width: 1
        border.color: palette.borderStrong

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 18
            spacing: 14

            ColumnLayout {
                Layout.fillWidth: true
                spacing: 4

                Text {
                    Layout.fillWidth: true
                    text: pluginSettings.panelTitle
                    color: palette.textPrimary
                    font.pixelSize: 22
                    font.weight: Font.DemiBold
                    wrapMode: Text.Wrap
                }

                Text {
                    Layout.fillWidth: true
                    text: pluginSettings.lastUpdated === "" ? "Waiting for payload" : "Updated " + pluginSettings.lastUpdated
                    color: palette.textSecondary
                    font.pixelSize: 12
                    wrapMode: Text.Wrap
                }
            }

            Flickable {
                Layout.fillWidth: true
                Layout.fillHeight: true
                contentWidth: width
                contentHeight: renderer.implicitHeight
                clip: true

                DynamicNode {
                    id: renderer
                    width: parent.width
                    theme: palette
                    settings: pluginSettings
                    spec: root.interfaceSpec
                }
            }
        }
    }
}
