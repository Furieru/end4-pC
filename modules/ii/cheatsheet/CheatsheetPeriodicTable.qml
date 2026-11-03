pragma ComponentBehavior: Bound
import "periodic_table.js" as PTable
import qs.modules.common
import qs.modules.common.functions
import qs.modules.common.widgets
import QtQuick
import QtQuick.Layouts

Item {
    id: root

    readonly property var elements: PTable.elements
    readonly property var series: PTable.series
    readonly property var categories: PTable.categoryList

    property string selectedCategory: "all"
    property var activeElement: null

    property real cellSpacing: 4
    property real columnGap: 18
    property real rowGap: 18
    property real tileSize: 66

    implicitWidth: mainColumn.implicitWidth
    implicitHeight: mainColumn.implicitHeight

    ColumnLayout {
        id: mainColumn
        anchors.centerIn: parent
        spacing: 12

        // Category Filter Chips & Info Row
        RowLayout {
            Layout.fillWidth: true
            Layout.alignment: Qt.AlignHCenter
            spacing: 8

            // Filter Chips Flow/Row
            Row {
                spacing: 6
                Layout.alignment: Qt.AlignVCenter

                Repeater {
                    model: root.categories

                    delegate: RippleButton {
                        id: chip
                        required property var modelData

                        readonly property bool isSelected: root.selectedCategory === chip.modelData.id
                        readonly property bool isDark: Appearance.m3colors.darkmode
                        readonly property color catColor: chip.modelData.id === 'all'
                            ? Appearance.m3colors.m3primaryContainer
                            : PTable.getColor(chip.modelData.id, isDark)
                        readonly property color catOnColor: chip.modelData.id === 'all'
                            ? Appearance.m3colors.m3onPrimaryContainer
                            : PTable.getOnColor(chip.modelData.id, isDark)

                        implicitHeight: 28
                        implicitWidth: chipRow.implicitWidth + 18
                        buttonRadius: Appearance.rounding.full

                        colBackground: isSelected
                            ? catColor
                            : (hovered ? ColorUtils.transparentize(catColor, 0.7) : ColorUtils.transparentize(Appearance.colors.colLayer2, 0.5))

                        Behavior on colBackground {
                            ColorAnimation { duration: 180; easing.type: Easing.OutCubic }
                        }

                        border: true
                        borderWidth: isSelected ? 1.5 : 1
                        colBorder: isSelected
                            ? catOnColor
                            : (hovered ? catColor : ColorUtils.transparentize(Appearance.colors.colOnLayer1, 0.8))

                        Row {
                            id: chipRow
                            anchors.centerIn: parent
                            spacing: 5

                            Rectangle {
                                width: 8
                                height: 8
                                radius: 4
                                anchors.verticalCenter: parent.verticalCenter
                                color: chip.modelData.id === 'all' ? Appearance.m3colors.m3primary : chip.catColor
                                visible: chip.modelData.id !== 'all'
                                border.width: 1
                                border.color: chip.catOnColor
                            }

                            StyledText {
                                text: chip.modelData.name
                                font.pixelSize: Appearance.font.pixelSize.smallest
                                font.weight: chip.isSelected ? Font.Bold : Font.Normal
                                color: chip.isSelected ? chip.catOnColor : Appearance.colors.colOnLayer1
                                anchors.verticalCenter: parent.verticalCenter
                            }
                        }

                        onClicked: {
                            if (root.selectedCategory === chip.modelData.id) {
                                root.selectedCategory = "all";
                            } else {
                                root.selectedCategory = chip.modelData.id;
                            }
                        }
                    }
                }
            }

            Item { Layout.fillWidth: true }

            // Active Element Quick Inspector Card
            Rectangle {
                Layout.preferredHeight: 32
                Layout.preferredWidth: 320
                radius: Appearance.rounding.verysmall
                color: ColorUtils.transparentize(Appearance.colors.colLayer2, 0.4)
                border.width: 1
                border.color: ColorUtils.transparentize(Appearance.colors.colOnLayer1, 0.85)

                RowLayout {
                    anchors.fill: parent
                    anchors.leftMargin: 10
                    anchors.rightMargin: 10
                    spacing: 8

                    StyledText {
                        text: root.activeElement ? `${root.activeElement.name} (${root.activeElement.symbol})` : "元素周期表速查"
                        font.pixelSize: Appearance.font.pixelSize.small
                        font.weight: Font.Bold
                        color: Appearance.colors.colPrimary
                    }

                    StyledText {
                        text: root.activeElement ? `#${root.activeElement.number} • ${root.activeElement.weight} u` : "Material You 质感配色"
                        font.pixelSize: Appearance.font.pixelSize.smallest
                        color: Appearance.colors.colOnLayer1
                        opacity: 0.8
                    }

                    Item { Layout.fillWidth: true }

                    StyledText {
                        text: root.activeElement ? (PTable.niceTypes[root.activeElement.type] ?? root.activeElement.type) : "点击元素可复制"
                        font.pixelSize: Appearance.font.pixelSize.smallest - 1
                        color: Appearance.colors.colSecondary
                        elide: Text.ElideRight
                        Layout.maximumWidth: 120
                    }
                }
            }
        }

        // Main Table Layout (Periods 1-7)
        Column {
            id: tableLayout
            Layout.alignment: Qt.AlignHCenter
            spacing: root.cellSpacing

            Repeater {
                model: root.elements

                delegate: Row {
                    id: mainRow
                    spacing: root.columnGap
                    required property var modelData

                    // Left block: Groups 1-3
                    Row {
                        spacing: root.cellSpacing
                        Repeater {
                            model: mainRow.modelData.slice(0, 3)
                            delegate: ElementTile {
                                required property var modelData
                                element: modelData
                                activeCategory: root.selectedCategory
                                implicitWidth: root.tileSize
                                implicitHeight: root.tileSize
                                onElementSelected: data => root.activeElement = data
                            }
                        }
                    }

                    // Right block: Groups 4-18
                    Row {
                        spacing: root.cellSpacing
                        Repeater {
                            model: mainRow.modelData.slice(3, 18)
                            delegate: ElementTile {
                                required property var modelData
                                element: modelData
                                activeCategory: root.selectedCategory
                                implicitWidth: root.tileSize
                                implicitHeight: root.tileSize
                                onElementSelected: data => root.activeElement = data
                            }
                        }
                    }
                }
            }

            // Gap between main table and f-block series
            Item {
                implicitHeight: root.rowGap - root.cellSpacing
                implicitWidth: 1
            }

            // Bottom series rows: Lanthanoids & Actinoids
            Repeater {
                model: root.series

                delegate: Row {
                    id: seriesRow
                    spacing: root.columnGap
                    required property var modelData

                    // Left block spacer (3 columns)
                    Row {
                        spacing: root.cellSpacing
                        Repeater {
                            model: seriesRow.modelData.slice(0, 3)
                            delegate: ElementTile {
                                required property var modelData
                                element: modelData
                                activeCategory: root.selectedCategory
                                implicitWidth: root.tileSize
                                implicitHeight: root.tileSize
                                onElementSelected: data => root.activeElement = data
                            }
                        }
                    }

                    // Right block: 14 elements + 1 spacer
                    Row {
                        spacing: root.cellSpacing
                        Repeater {
                            model: seriesRow.modelData.slice(3, 18)
                            delegate: ElementTile {
                                required property var modelData
                                element: modelData
                                activeCategory: root.selectedCategory
                                implicitWidth: root.tileSize
                                implicitHeight: root.tileSize
                                onElementSelected: data => root.activeElement = data
                            }
                        }
                    }
                }
            }
        }
    }
}
