import QtQuick
import Quickshell
import qs.Commons as Commons
import qs.Ui

BarWidget {
    id: root
    moduleName: "maru.bar-layout-toggle"
    readonly property bool islandsActive: root.setting("islands", false) === true

    implicitWidth: button.implicitWidth
    implicitHeight: button.implicitHeight

    function toggleLayout() {
        if (!root.vertical)
            Quickshell.execDetached(["omarchy", "bar", "set", root.moduleName,
                                    "islands", islandsActive ? "false" : "true", "--json"]);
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
