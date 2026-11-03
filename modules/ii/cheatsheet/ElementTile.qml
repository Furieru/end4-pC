pragma ComponentBehavior: Bound
import "periodic_table.js" as PTable
import qs.modules.common
import qs.modules.common.functions
import qs.modules.common.widgets
import QtQuick
import Quickshell

Item {
    id: root

    required property var element
    property string activeCategory: "all"
    signal elementSelected(var elementData)

    readonly property bool isEmpty: !element || element.type === "empty"
    readonly property bool isDark: Appearance.m3colors.darkmode
    readonly property bool isCategoryMatch: isEmpty || activeCategory === "all"
        || element.type === activeCategory
        || (activeCategory === "lanthanoid" && (element.type === "lanthanum" || element.type === "lanthanoid"))
        || (activeCategory === "actinoid" && (element.type === "actinium" || element.type === "actinoid"))

    implicitHeight: 68
    implicitWidth: 68
    enabled: !isEmpty

    opacity: isEmpty ? 0 : (isCategoryMatch ? 1.0 : 0.22)
    Behavior on opacity {
        NumberAnimation { duration: 220; easing.type: Easing.OutCubic }
    }

    scale: isEmpty ? 1.0 : (mouseArea.pressed ? 0.93 : (mouseArea.containsMouse ? 1.13 : (isCategoryMatch ? 1.0 : 0.94)))
    Behavior on scale {
        SpringAnimation { spring: 5.5; damping: 0.35; epsilon: 0.005 }
    }

    z: mouseArea.containsMouse ? 50 : 1

    readonly property color baseColor: isEmpty ? "transparent" : PTable.getColor(element.type, isDark)
    readonly property color onColor: isEmpty ? "transparent" : PTable.getOnColor(element.type, isDark)
    readonly property color hoverColor: isEmpty ? "transparent" : ColorUtils.mix(baseColor, isDark ? "#FFFFFF" : "#000000", isDark ? 0.80 : 0.88)

    Rectangle {
        id: bgCard
        anchors.fill: parent
        radius: Appearance.rounding.verysmall
        color: mouseArea.containsMouse ? root.hoverColor : root.baseColor

        border.width: mouseArea.containsMouse ? 2 : 1
        border.color: mouseArea.containsMouse ? root.onColor : ColorUtils.transparentize(root.onColor, 0.80)

        Behavior on color {
            ColorAnimation { duration: 160; easing.type: Easing.OutCubic }
        }
        Behavior on border.color {
            ColorAnimation { duration: 160; easing.type: Easing.OutCubic }
        }

        // Atomic number (top-left)
        StyledText {
            id: elementNumber
            anchors {
                top: parent.top
                left: parent.left
                topMargin: 4
                leftMargin: 6
            }
            text: root.isEmpty ? "" : root.element.number
            font.pixelSize: Appearance.font.pixelSize.smallest
            font.weight: Font.DemiBold
            color: root.onColor
            opacity: 0.9
        }

        // Atomic weight (top-right)
        StyledText {
            id: elementWeight
            anchors {
                top: parent.top
                right: parent.right
                topMargin: 4
                rightMargin: 6
            }
            text: root.isEmpty ? "" : (typeof root.element.weight === 'number' ? root.element.weight.toFixed(root.element.weight >= 100 ? 1 : 2) : root.element.weight)
            font.pixelSize: Appearance.font.pixelSize.smallest - 1
            color: root.onColor
            opacity: 0.75
        }

        // Element symbol (center)
        StyledText {
            id: elementSymbol
            anchors.centerIn: parent
            anchors.verticalCenterOffset: -2
            text: root.isEmpty ? "" : root.element.symbol
            font.pixelSize: Appearance.font.pixelSize.huge
            font.weight: Font.Bold
            color: root.onColor

            scale: copyBadge.visible ? 0.8 : 1.0
            Behavior on scale {
                SpringAnimation { spring: 6; damping: 0.4 }
            }
        }

        // Element name (bottom)
        StyledText {
            id: elementName
            anchors {
                bottom: parent.bottom
                horizontalCenter: parent.horizontalCenter
                bottomMargin: 4
            }
            width: parent.width - 8
            text: root.isEmpty ? "" : root.element.name
            font.pixelSize: Appearance.font.pixelSize.smallest - 1
            horizontalAlignment: Text.AlignHCenter
            elide: Text.ElideRight
            color: root.onColor
            opacity: 0.85
        }

        // Interactive "Copied!" Badge overlay
        Rectangle {
            id: copyBadge
            anchors.fill: parent
            radius: bgCard.radius
            color: ColorUtils.mix(root.onColor, Appearance.m3colors.m3primary, 0.4)
            visible: false
            opacity: 0

            StyledText {
                anchors.centerIn: parent
                text: "已复制"
                font.pixelSize: Appearance.font.pixelSize.small
                font.weight: Font.Bold
                color: root.baseColor
            }
        }

        SequentialAnimation {
            id: copyAnim
            ScriptAction {
                script: {
                    copyBadge.visible = true;
                    copyBadge.opacity = 1;
                }
            }
            PauseAnimation { duration: 700 }
            NumberAnimation {
                target: copyBadge
                property: "opacity"
                to: 0
                duration: 250
                easing.type: Easing.OutQuad
            }
            ScriptAction {
                script: {
                    copyBadge.visible = false;
                }
            }
        }

        MouseArea {
            id: mouseArea
            anchors.fill: parent
            hoverEnabled: !root.isEmpty
            cursorShape: root.isEmpty ? Qt.ArrowCursor : Qt.PointingHandCursor

            onEntered: {
                if (!root.isEmpty) {
                    root.elementSelected(root.element);
                }
            }

            onClicked: {
                if (!root.isEmpty) {
                    Quickshell.clipboardText = root.element.symbol;
                    copyAnim.restart();
                    root.elementSelected(root.element);
                }
            }
        }
    }

    StyledToolTip {
        extraVisibleCondition: !root.isEmpty && mouseArea.containsMouse
        text: root.isEmpty ? "" : `${root.element.name} (${root.element.symbol}) • #${root.element.number}\n${PTable.niceTypes[root.element.type] ?? root.element.type}\n原子量: ${root.element.weight} u (点击复制符号)`
    }
}
