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
    readonly property var categoryList: PTable.categoryList

    property string selectedCategory: "all"

    property real cellSpacing: 3
    property real columnGap: 18
    property real rowGap: 20
    property real tileSize: 68

    implicitWidth: mainLayout.implicitWidth
    implicitHeight: mainLayout.implicitHeight

    ColumnLayout {
        id: mainLayout
        anchors.centerIn: parent
        spacing: 12

        // Material You / end4-pC Category Toolbar
        Toolbar {
            Layout.alignment: Qt.AlignHCenter
            enableShadow: false
            colBackground: ColorUtils.transparentize(Appearance.colors.colSurfaceContainerLow, 0.4)
            implicitHeight: 46
            padding: 3

            ToolbarTabBar {
                id: categoryTabBar
                tabButtonList: root.categoryList

                onCurrentIndexChanged: {
                    if (currentIndex >= 0 && currentIndex < root.categoryList.length) {
                        root.selectedCategory = root.categoryList[currentIndex].id;
                    }
                }

                delegate: RippleButton {
                    id: tabBtn
                    required property int index
                    required property var modelData
                    readonly property bool current: index === categoryTabBar.currentIndex
                    readonly property bool isDark: Appearance.m3colors.darkmode
                    readonly property color catColor: modelData.id === 'all'
                        ? Appearance.colors.colPrimary
                        : PTable.getColor(modelData.id, isDark)

                    horizontalPadding: 11
                    implicitHeight: 38
                    implicitWidth: implicitContentWidth + horizontalPadding * 2
                    buttonRadius: height / 2

                    colBackground: "transparent"
                    colBackgroundHover: ColorUtils.transparentize(Appearance.colors.colOnSurface, current ? 1 : 0.95)
                    colRipple: ColorUtils.transparentize(Appearance.colors.colOnSurface, 0.92)

                    contentItem: Row {
                        anchors.centerIn: parent
                        spacing: 6

                        Rectangle {
                            width: 8
                            height: 8
                            radius: 4
                            anchors.verticalCenter: parent.verticalCenter
                            color: tabBtn.catColor
                            visible: tabBtn.modelData.id !== 'all'
                        }

                        MaterialSymbol {
                            anchors.verticalCenter: parent.verticalCenter
                            iconSize: 18
                            text: tabBtn.modelData.icon ?? "apps"
                            visible: tabBtn.modelData.id === 'all'
                            color: tabBtn.current ? Appearance.colors.colOnSecondaryContainer : Appearance.colors.colOnSurface
                        }

                        StyledText {
                            anchors.verticalCenter: parent.verticalCenter
                            text: tabBtn.modelData.name
                            font.pixelSize: Appearance.font.pixelSize.smaller
                            font.weight: tabBtn.current ? Font.DemiBold : Font.Normal
                            color: tabBtn.current ? Appearance.colors.colOnSecondaryContainer : Appearance.colors.colOnSurface
                        }
                    }

                    onClicked: {
                        categoryTabBar.setCurrentIndex(index);
                    }
                }
            }
        }

        // Periodic Table Grid
        Column {
            id: tableGrid
            Layout.alignment: Qt.AlignHCenter
            spacing: root.cellSpacing

            // Main table rows (Periods 1-7)
            Repeater {
                model: root.elements

                delegate: Row {
                    id: mainRow
                    spacing: root.columnGap
                    required property var modelData

                    // Left block: Groups 1-3 (3 columns)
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
                            }
                        }
                    }

                    // Right block: Groups 4-18 (15 columns)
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
                            }
                        }
                    }
                }
            }

            // Vertical gap between main table and f-block series
            Item {
                implicitHeight: root.rowGap - root.cellSpacing
                implicitWidth: 1
            }

            // Bottom series rows: Lanthanoids (58-71) & Actinoids (90-103)
            Repeater {
                model: root.series

                delegate: Row {
                    id: seriesRow
                    spacing: root.columnGap
                    required property var modelData

                    // Left block spacer: 3 empty cells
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
                            }
                        }
                    }

                    // Right block: 14 elements (Cols 4-17) + 1 empty spacer (Col 18)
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
                            }
                        }
                    }
                }
            }
        }
    }
}
