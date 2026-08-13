pragma ComponentBehavior: Bound

import qs.services
import qs.modules.common
import qs.modules.common.widgets
import QtQuick
import QtQuick.Layouts
import Quickshell

// Renders one Section from get_keybinds.py's output:
// { name: string, keybinds: [{mods:[...], key, dispatcher, params, comment}], children: [Section, ...] }
//
// Note: the nested "children" repeater below loads this SAME file again via a
// Loader{source:...} rather than instantiating <CheatsheetKeybindsSection> directly.
// QML's compiler refuses direct self-reference ("Type is instantiated recursively"),
// even though this exact tree pattern is fine at runtime. Loading by string path
// defers resolution to runtime and sidesteps the compile-time check.
Column {
    id: root
    required property var sectionData
    property int depth: 0
    spacing: 6

    visible: (sectionData.keybinds?.length ?? 0) > 0 || (sectionData.children?.length ?? 0) > 0

    StyledText {
        visible: (root.sectionData.name?.length ?? 0) > 0
        text: root.sectionData.name
        font.pixelSize: root.depth === 0 ? Appearance.font.pixelSize.title : Appearance.font.pixelSize.larger
        font.bold: root.depth === 0
    }

    Column {
        spacing: 4
        leftPadding: root.depth > 0 ? 12 : 0

        Repeater {
            model: root.sectionData.keybinds ?? []
            delegate: BindLine {
                required property var modelData
                keyData: modelData
            }
        }
    }

    Column {
        spacing: 10
        leftPadding: 12

        Repeater {
            model: root.sectionData.children ?? []
            delegate: Loader {
                id: subLoader
                required property var modelData
                property int childDepth: root.depth + 1

                Component.onCompleted: {
                    setSource("CheatsheetKeybindsSection.qml", {
                        "sectionData": subLoader.modelData,
                        "depth": subLoader.childDepth
                    });
                }
            }
        }
    }

    component BindLine: Row {
        id: bindLine
        required property var keyData
        spacing: 16

        Row {
            spacing: 4
            anchors.verticalCenter: parent.verticalCenter

            Repeater {
                model: bindLine.keyData.mods ?? []
                delegate: KeyboardKey {
                    required property var modelData
                    key: modelData
                }
            }

            StyledText {
                visible: (bindLine.keyData.mods?.length ?? 0) > 0
                anchors.verticalCenter: parent.verticalCenter
                text: "+"
            }

            KeyboardKey {
                anchors.verticalCenter: parent.verticalCenter
                key: bindLine.keyData.key
            }
        }

        StyledText {
            anchors.verticalCenter: parent.verticalCenter
            font.pixelSize: Appearance.font.pixelSize.smaller
            text: bindLine.keyData.comment
        }
    }
}
