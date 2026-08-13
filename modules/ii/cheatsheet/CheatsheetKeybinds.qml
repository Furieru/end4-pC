pragma ComponentBehavior: Bound

import qs.services
import qs.modules.common
import qs.modules.common.widgets
import QtQuick
import QtQuick.Layouts
import Quickshell

// Adapted for end4-pC: HyprlandKeybinds.keybinds is a tree ({ children: [Section, ...] }),
// not the flat hyprctl-binds array that upstream ii's version expects.
Item {
    id: root
    property real padding: 4
    implicitWidth: QsWindow?.window?.screen.width * 0.7 ?? 0
    implicitHeight: QsWindow?.window?.screen.height * 0.7 ?? 0

    StyledFlickable {
        id: flickable
        clip: true
        anchors.fill: parent
        anchors.margins: Appearance.rounding.small
        contentWidth: width
        contentHeight: flow.implicitHeight

        Flow {
            id: flow
            width: flickable.width
            flow: Flow.LeftToRight
            spacing: 24

            Repeater {
                model: [
                    { "name": "Shell", "keybinds": HyprlandKeybinds.keybinds.keybinds ?? [], "children": [] },
                    ...(HyprlandKeybinds.keybinds.children ?? [])
                ]
                delegate: CheatsheetKeybindsSection {
                    required property var modelData
                    sectionData: modelData
                    width: 340
                }
            }
        }
    }

    ScrollEdgeFade {
        target: flickable
        vertical: true
        color: Appearance.colors.colLayer0Base
    }
}
