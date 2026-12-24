import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Hyprland

ShellRoot {
    id: root

    readonly property string dir: Quickshell.env("XDG_RUNTIME_DIR") + "/hyprwhspr/"
    readonly property color accent: "#E6D3B0"
    readonly property color cream: "#E6D3B0"
    readonly property color danger: "#E5484D"
    readonly property int bars: 24

    property string state: ""
    property var history: Array(bars).fill(0)
    property real phase: 0

    readonly property color stateColor: state === "processing" ? cream
        : state === "error" ? danger : accent

    onStateChanged: if (state !== "recording" && state !== "paused") history = Array(bars).fill(0)

    FileView {
        id: stateFile
        path: root.dir + "visualizer_state"
        printErrors: false
        onLoaded: root.state = text().trim()
        onLoadFailed: root.state = ""
    }

    FileView {
        id: levelFile
        path: root.dir + "audio_level"
        printErrors: false
        onLoaded: {
            const level = Math.min(1, Math.max(0, Number(text().trim()) || 0));
            const loud = Math.sqrt(level);
            root.history = root.history.map(current => {
                const target = loud * (0.3 + 0.7 * Math.random());
                return target > current ? 0.5 * target + 0.5 * current : Math.max(target, current * 0.85);
            });
        }
    }

    Timer {
        interval: root.state === "" ? 150 : 60
        running: true
        repeat: true
        onTriggered: {
            stateFile.reload();
            if (root.state === "recording")
                levelFile.reload();
        }
    }

    NumberAnimation on phase {
        from: 0
        to: 2 * Math.PI
        duration: 1200
        loops: Animation.Infinite
        running: root.state === "processing"
    }

    PanelWindow {
        screen: Quickshell.screens.find(s => s.name === Hyprland.focusedMonitor?.name) ?? Quickshell.screens[0]
        anchors.bottom: true
        margins.bottom: 16
        implicitWidth: 232
        implicitHeight: 62
        color: "transparent"
        exclusionMode: ExclusionMode.Ignore
        WlrLayershell.layer: WlrLayer.Overlay
        WlrLayershell.namespace: "dictation"
        mask: Region {}
        visible: pill.opacity > 0

        Rectangle {
            id: pill
            anchors.centerIn: parent
            width: 210
            height: 48
            radius: 24
            color: "#F5000000"
            border.width: 1.5
            border.color: Qt.alpha(root.stateColor, 0.9)
            opacity: root.state === "" || root.state === "success" ? 0 : 1
            scale: opacity === 0 ? 0.94 : 1

            Behavior on opacity { NumberAnimation { duration: 180 } }
            Behavior on scale { NumberAnimation { duration: 180; easing.type: Easing.OutCubic } }
            Behavior on border.color { ColorAnimation { duration: 200 } }

            Row {
                anchors.centerIn: parent
                height: 34
                spacing: 3

                Repeater {
                    model: root.bars

                    Rectangle {
                        required property int index
                        anchors.verticalCenter: parent.verticalCenter
                        width: 4
                        radius: 2
                        height: {
                            if (root.state === "processing")
                                return 6 + 18 * (0.5 + 0.5 * Math.sin(root.phase - index * 0.5));
                            return 4 + 28 * Math.min(1, root.history[index]);
                        }
                        color: root.stateColor
                        opacity: root.state === "paused" ? 0.4 : 1

                        Behavior on height {
                            enabled: root.state !== "processing"
                            NumberAnimation { duration: 60 }
                        }
                        Behavior on color { ColorAnimation { duration: 200 } }
                    }
                }
            }
        }
    }
}
