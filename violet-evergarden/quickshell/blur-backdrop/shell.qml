// Violet Evergarden — blurred wallpaper for the niri Overview backdrop.
//
// A fullscreen background-layer surface showing a pre-blurred copy of the
// wallpaper. niri's layer-rule in config.kdl matches this namespace and draws
// it into the Overview backdrop (and the gap between workspaces) instead of
// onto a workspace.
//
// Deploy to: ~/.config/quickshell/blur-backdrop/shell.qml
import QtQuick
import Quickshell
import Quickshell.Wayland

ShellRoot {
    Variants {
        model: Quickshell.screens

        PanelWindow {
            required property var modelData
            screen: modelData

            WlrLayershell.layer: WlrLayer.Background
            WlrLayershell.namespace: "blur-backdrop"
            WlrLayershell.exclusionMode: ExclusionMode.Ignore

            anchors.top: true
            anchors.bottom: true
            anchors.left: true
            anchors.right: true

            color: "transparent"

            Image {
                anchors.fill: parent
                source: "file://" + Quickshell.env("HOME") + "/.cache/niri-blur/wallpaper-blur.jpg"
                fillMode: Image.PreserveAspectCrop
                asynchronous: true
                cache: true
                smooth: true
            }
        }
    }
}
