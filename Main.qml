import QtQuick
import QtCore
import Quickshell.Io
import qs.Commons

Item {
    id: root

    property var pluginApi: null

    Settings {
        id: pluginSettings
        category: "noctalia-dynamic-ui"
        property string panelTitle: "Dynamic UI"
        property string interfaceSpecJson: ""
        property string lastUpdated: ""
        property string lastActionId: ""
        property string lastActionPayloadJson: ""
    }

    function updateSpec(specJson, title) {
        if (typeof specJson !== "string" || specJson.trim() === "") {
            Logger.w("DynamicUI", "Ignoring empty interface payload")
            return false
        }

        try {
            JSON.parse(specJson)
        } catch (error) {
            Logger.w("DynamicUI", "Rejected invalid interface payload: " + error)
            return false
        }

        pluginSettings.interfaceSpecJson = specJson
        if (typeof title === "string" && title.trim() !== "")
            pluginSettings.panelTitle = title
        pluginSettings.lastUpdated = new Date().toISOString()
        return true
    }

    function withScreen(callback) {
        if (!pluginApi || !callback)
            return

        pluginApi.withCurrentScreen(function(screen) {
            callback(screen)
        })
    }

    IpcHandler {
        target: "plugin:noctalia-dynamic-ui"

        function toggle() {
            root.withScreen(function(screen) {
                pluginApi.togglePanel(screen)
            })
        }

        function togglePanel() {
            toggle()
        }

        function clearInterface() {
            pluginSettings.interfaceSpecJson = ""
            pluginSettings.lastUpdated = new Date().toISOString()
        }

        function setTitle(title) {
            if (typeof title === "string" && title.trim() !== "")
                pluginSettings.panelTitle = title
        }

        function setInterface(specJson) {
            updateSpec(specJson, "")
        }

        function showInterface(specJson, title) {
            if (!updateSpec(specJson, title))
                return

            root.withScreen(function(screen) {
                pluginApi.openPanel(screen)
            })
        }

        function getLastActionId() {
            return pluginSettings.lastActionId
        }

        function getLastActionPayload() {
            return pluginSettings.lastActionPayloadJson
        }
    }

    Component.onCompleted: {
        Logger.i("DynamicUI", "Main component loaded")
    }
}
