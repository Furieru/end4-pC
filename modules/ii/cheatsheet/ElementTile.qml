import "periodic_table.js" as PTable
import qs.modules.common
import qs.modules.common.functions
import qs.modules.common.widgets
import QtQuick
import Quickshell

RippleButton {
    id: root

    required property var element
    property string activeCategory: "all"
    readonly property bool isEmpty: !element || element.type === "empty"
    readonly property bool isDark: Appearance.m3colors.darkmode
    readonly property bool isCategoryMatch: activeCategory === "all" || (element && (element.type === activeCategory || (activeCategory === "reactive_nonmetal" && element.type === "nonmetal")))

    enabled: !isEmpty
    opacity: isEmpty ? 0 : (hovered ? 1.0 : (isCategoryMatch ? 1.0 : 0.22))
    Behavior on opacity {
        NumberAnimation { duration: 220; easing.type: Easing.OutCubic }
    }

    implicitHeight: 68
    implicitWidth: 68
    buttonRadius: Appearance.rounding.verysmall / 2

    colBackground: isEmpty ? "transparent" : PTable.getColor(element.type, isDark)
    colBackgroundHover: isEmpty ? "transparent" : ColorUtils.mix(colBackground, isDark ? "#FFFFFF" : "#000000", isDark ? 0.85 : 0.90)
    colRipple: isEmpty ? "transparent" : ColorUtils.transparentize(onColor, 0.7)

    Behavior on colBackground {
        ColorAnimation { duration: 160; easing.type: Easing.OutCubic }
    }

    scale: isEmpty ? 1.0 : (root.down ? 0.94 : (hovered ? 1.08 : (isCategoryMatch && activeCategory !== "all" ? 1.02 : 1.0)))
    Behavior on scale {
        SpringAnimation { spring: 6; damping: 0.35; epsilon: 0.005 }
    }
    z: hovered ? 10 : 1

    readonly property color onColor: isEmpty ? "transparent" : PTable.getOnColor(element.type, isDark)

    // Atomic number (top-left)
    StyledText {
        id: elementNumber
        anchors {
            top: parent.top
            left: parent.left
            topMargin: 4
            leftMargin: 5
        }
        text: root.isEmpty ? "" : root.element.number
        font.pixelSize: Appearance.font.pixelSize.smallest
        font.weight: Font.Medium
        color: root.onColor
        opacity: 0.9
    }

    // Atomic weight / mass (top-right)
    StyledText {
        id: elementWeight
        anchors {
            top: parent.top
            right: parent.right
            topMargin: 4
            rightMargin: 5
        }
        text: root.isEmpty ? "" : root.element.weight
        font.pixelSize: Appearance.font.pixelSize.smallest
        color: root.onColor
        opacity: 0.75
    }

    // Element symbol (center)
    StyledText {
        id: elementSymbol
        anchors.centerIn: parent
        anchors.verticalCenterOffset: -1
        text: root.isEmpty ? "" : root.element.symbol
        font.pixelSize: Appearance.font.pixelSize.huge
        font.weight: Font.DemiBold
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
        font.pixelSize: Appearance.font.pixelSize.smallest
        horizontalAlignment: Text.AlignHCenter
        elide: Text.ElideRight
        color: root.onColor
        opacity: 0.85
    }

    // Subtle "Copied!" feedback badge overlay
    Rectangle {
        id: copyBadge
        anchors.fill: parent
        radius: root.buttonRadius
        color: ColorUtils.mix(root.onColor, Appearance.m3colors.m3primary, 0.25)
        visible: false
        opacity: 0

        StyledText {
            anchors.centerIn: parent
            text: "Copied!"
            font.pixelSize: Appearance.font.pixelSize.small
            font.weight: Font.Bold
            color: root.colBackground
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
        PauseAnimation { duration: 650 }
        NumberAnimation {
            target: copyBadge
            property: "opacity"
            to: 0
            duration: 200
            easing.type: Easing.OutQuad
        }
        ScriptAction {
            script: {
                copyBadge.visible = false;
            }
        }
    }

    StyledToolTip {
        extraVisibleCondition: !root.isEmpty && root.hovered
        text: root.isEmpty ? "" : `${root.element.name} (${root.element.symbol}) • #${root.element.number}\n${PTable.niceTypes[root.element.type] ?? root.element.type} • Weight: ${root.element.weight} u`
    }

    onClicked: {
        if (!root.isEmpty) {
            Quickshell.clipboardText = root.element.symbol;
            copyAnim.restart();
        }
    }
}
