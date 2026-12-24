import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import Quickshell.Services.UPower
import qs.plugins
import qs.bar
import qs.system
import qs.theme
import qs.notifications

ShellRoot {
    id: root

    Stats {
        id: systemStats
    }

    Registry { id: externalPlugins }

    // battery-monitor.sh puts the power profile and the brightness back when the
    // charger goes in, but its timer only fires every 30 seconds. Running it at
    // the moment the charger is plugged in or pulled out makes that immediate.
    // On a machine with no battery the state never changes and this never runs.
    Connections {
        target: UPower.displayDevice
        function onStateChanged() {
            Quickshell.execDetached(["systemctl", "--user", "start", "--no-block", "battery-monitor.service"])
        }
    }

    // One panel at a time across every monitor: the bar that has it open, or null.
    readonly property var panelOwner: bars.instances.find(bar => bar.openPanel !== "") ?? null

    function closeOthers(opener) {
        bars.instances.forEach(bar => { if (bar !== opener) bar.openPanel = "" })
    }

    Variants {
        id: bars
        model: Quickshell.screens

        Bar {
            pluginRegistry: externalPlugins
            visible: !root.barsHidden
            stats: systemStats
            panelOwner: root.panelOwner
            onOpened: opener => root.closeOthers(opener)
        }
    }

    NotificationPopups {}

    // Lets a keybinding open a panel: qs -p <this directory> ipc call bar toggle power
    IpcHandler {
        target: "bar"

        // Toggles a panel on the bar of the focused monitor.
        function toggle(panel: string): void {
            const focused = Hyprland.focusedMonitor?.name
            const bar = bars.instances.find(b => b.screen?.name === focused) ?? bars.instances[0]
            if (bar) bar.toggle(externalPlugins.resolvePanel(panel))
        }

        // Hides the bars, or shows them again.
        function toggleVisible(): void {
            root.barsHidden = !root.barsHidden
        }

        // Closes every notification on screen.
        function dismissNotifications(): void {
            Notifications.dismissAll()
        }
    }
}
