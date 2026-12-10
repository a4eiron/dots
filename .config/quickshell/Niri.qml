pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
    id: root

    property var workspaces: []
    property var windows: []
    property var focusedId: null

    readonly property string appName: {
        const win = windows.find(w => w.id === focusedId);
        if (!win || !win.app_id)
            return "Desktop";
        const name = win.app_id.split(".").pop();
        return name.charAt(0).toUpperCase() + name.slice(1);
    }

    function handle(event) {
        if (event.WorkspacesChanged) {
            workspaces = event.WorkspacesChanged.workspaces;
        } else if (event.WorkspaceActivated) {
            const {
                id,
                focused
            } = event.WorkspaceActivated;
            const target = workspaces.find(w => w.id === id);
            if (!target)
                return;
            workspaces = workspaces.map(w => Object.assign({}, w, {
                    is_active: w.output === target.output ? w.id === id : w.is_active,
                    is_focused: focused ? w.id === id : w.is_focused
                }));
        } else if (event.WorkspaceUrgencyChanged) {
            const {
                id,
                urgent
            } = event.WorkspaceUrgencyChanged;
            workspaces = workspaces.map(w => w.id === id ? Object.assign({}, w, {
                    is_urgent: urgent
                }) : w);
        } else if (event.WindowsChanged) {
            windows = event.WindowsChanged.windows;
            const win = windows.find(w => w.is_focused);
            focusedId = win ? win.id : null;
        } else if (event.WindowOpenedOrChanged) {
            const win = event.WindowOpenedOrChanged.window;
            windows = windows.filter(w => w.id !== win.id).concat([win]);
            if (win.is_focused)
                focusedId = win.id;
        } else if (event.WindowClosed) {
            windows = windows.filter(w => w.id !== event.WindowClosed.id);
        } else if (event.WindowFocusChanged) {
            focusedId = event.WindowFocusChanged.id;
        }
    }

    Process {
        command: ["niri", "msg", "-j", "event-stream"]
        running: true

        stdout: SplitParser {
            onRead: line => {
                try {
                    root.handle(JSON.parse(line));
                } catch (e) {
                    console.warn("niri event:", e);
                }
            }
        }
    }
}
