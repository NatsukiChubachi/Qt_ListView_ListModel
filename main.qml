import QtQuick
import QtQuick.Controls

Window {

    width: 640
    height: 480
    visible: true
    title: qsTr("Qt_ListView_ListModel")


    /**
      * ListViewひな形
      */
    ListView {

        visible: false
        model: ["Apple", "Banana", "Orange"]

        anchors.fill: parent

        delegate: Rectangle {

            width: 200
            height: 50

            border.width: 1
            border.color: "black"

            Label {

                anchors.fill: parent
                text: modelData

                font.pixelSize: 24
                color: "black"
            }
        }
    }


    /**
     * todoリストのListViewに使用するListModel
     */
    ListModel {

        id: _todoListModel

        // 要素(1)
        ListElement {
            name: "朝８時までに起きる"
            done: true
        }

        // 要素(2)
        ListElement {
            name: "朝食を食べる"
            done: false
        }

        // 要素(3)
        ListElement {
            name: "学校へ行く"
            done: true
        }
    }


    /**
     * todoリストビューデザイン
     */
    ListView {

        width:  300
        height: 150
        anchors.top:  parent.top
        anchors.left: parent.left
        anchors.topMargin:  50
        anchors.leftMargin: 50

        // 表示に使用するListModelデータを指定する
        model: _todoListModel

        delegate: Rectangle {

            // １行全体のエリア
            width:  parent.width
            height: 50

            border.width: 1
            border.color: "black"

            // レイアウト簡易化のためにRowで左から順に配置する
            Row {

                // スペース
                Item {
                    width:  10
                    height: 50
                }

                // 「未達or済」のチェックボックス
                CheckBox {

                    width:  50
                    height: 50

                    // role名「done」の値を参照する
                    checked: done
                }

                // 「内容」を表示するラベル
                Label {

                    width:  230
                    height: 50

                    font.pixelSize: 24
                    color: "black"

                    // 見栄えをよくするために縦を中央寄せにする
                    verticalAlignment: Label.AlignVCenter

                    // role名「name」の値を参照する
                    text: name
                }

                // スペース
                Item {
                    width:  10
                    height: 50
                }

            }
        }
    }

}
