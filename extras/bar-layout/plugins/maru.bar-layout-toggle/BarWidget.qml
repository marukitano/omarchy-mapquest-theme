import QtQuick
import Quickshell
import Quickshell.Io
import qs.Commons as Commons
import qs.Ui

BarWidget {
    id: root
    moduleName: "maru.bar-layout-toggle"
    readonly property string islandsId: "maru.islands-v3"
    property bool islandsActive: false
    property bool configReady: false

    implicitWidth: button.implicitWidth
    implicitHeight: button.implicitHeight

    function toggleLayout() {
        if (!configReady)
            return;
        Quickshell.execDetached(["omarchy", "bar", "use", islandsActive ? "omarchy.bar" : islandsId]);
    }

    FileView {
        path: Quickshell.env("HOME") + "/.config/omarchy/shell.json"
        watchChanges: true
        onFileChanged: reload()
        onLoadFailed: root.configReady = false
        onLoaded: {
            try {
                root.islandsActive = JSON.parse(text()).bar?.id === root.islandsId;
                root.configReady = true;
            } catch (error) {
                root.configReady = false;
            }
        }
    }

    Commons.Translations {
        id: strings
        directory: Qt.resolvedUrl("i18n")
    }

    Commons.ShellIpc {
        target: "maru.bar-layout-toggle"
        function toggle(): void {
            root.toggleLayout();
        }
    }

    BarIconButton {
        id: button
        anchors.fill: parent
        bar: root.bar
        text: root.islandsActive ? "\uf0c8" : "\uf009"
        tooltipText: strings.t(root.islandsActive ? "layout.standard" : "layout.islands")

        onPressed: function (mouseButton) {
            if (mouseButton === Qt.LeftButton)
                root.toggleLayout();
        }
    }
}
