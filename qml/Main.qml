import QtQuick 2.15
import QtQuick.Controls 2.15
import SomniaVN 1.0

ApplicationWindow {
    id: win
    width: 1280
    height: 1024
    visible: true
    title: "SomniaVN"

    VNEngine { id: vn }

    function bgUrl(bgId) {
        if (bgId === "field") return "../assets/images/field.jpg"
        if (bgId === "hut") return "../assets/images/hut.jpg"
        if (bgId === "hut_inside") return "../assets/images/hut_inside.jpg"
        if (bgId === "candle") return "../assets/images/candle.jpg"
        if (bgId === "notebook") return "../assets/images/field_notebook.jpg"
        if (bgId === "open_notebook") return "../assets/images/open_notebook.jpg"
        if (bgId === "dot") return "../assets/images/dot.jpg"
        return ""
    }

    FocusScope {
        id: root
        anchors.fill: parent
        focus: true

        Keys.onPressed: (event) => {
            if (event.key === Qt.Key_Space || event.key === Qt.Key_Return) {
                vn.next()
                event.accepted = true
            }
        }

        Item {
            id: bgLayer
            anchors.fill: parent

            Image {
                id: bgBack
                anchors.fill: parent
                fillMode: Image.PreserveAspectCrop
                smooth: true
                opacity: 1.0
                source: bgUrl(vn.backgroundId)
            }

            Image {
                id: bgFront
                anchors.fill: parent
                fillMode: Image.PreserveAspectCrop
                smooth: true
                opacity: 0.0
            }

            function transitionTo(newSource) {
                if (bgBack.source === newSource)
                    return

                bgFront.source = newSource
                fadeIn.restart()
            }

            Connections {
                target: vn
                function onPageChanged() {
                    bgLayer.transitionTo(bgUrl(vn.backgroundId))
                }
            }

            SequentialAnimation {
                id: fadeIn
                running: false
                NumberAnimation { target: bgFront; property: "opacity"; to: 1.0; duration: 600; easing.type: Easing.InOutQuad }
                ScriptAction { script: { bgBack.source = bgFront.source; bgFront.opacity = 0.0; } }
            }
        }


        Rectangle {
            anchors.fill: parent
            gradient: Gradient {
                GradientStop { position: 0.0; color: "#00000000" }
                GradientStop { position: 1.0; color: "#66000000" }
            }
        }

        Effects {
            anchors.fill: parent
            petalsRunning: vn.effectId === "petals"
            candleRunning: vn.effectId === "candle"
        }

        Rectangle {
            id: box
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.bottom: parent.bottom
            anchors.margins: 32
            height: 220
            radius: 18
            color: "#801a0f0a"
            border.width: 1
            border.color: "#d8c7a0"
            opacity: 0.94

            Text {
                anchors.fill: parent
                anchors.margins: 22
                text: vn.fullText.substring(0, vn.visibleChars)
                color: "#f3e7cf"
                wrapMode: Text.WordWrap
                font.pixelSize: 22
                font.family: "Noto Serif"
                lineHeightMode: Text.ProportionalHeight
                lineHeight: 1.18
            }

            Text {
                anchors.right: parent.right
                anchors.bottom: parent.bottom
                anchors.margins: 14
                text: vn.lineFinished ? "▶" : ""
                color: "#f3e7cf"
                font.pixelSize: 22
                opacity: 0.85
            }
        }

        Timer {
            interval: 16
            running: true
            repeat: true
            onTriggered: {
                if (!vn.lineFinished) vn.tick(1)
            }
        }

        MouseArea {
            anchors.fill: parent
            onClicked: vn.next()
        }

        Text {
            anchors.top: parent.top
            anchors.right: parent.right
            anchors.margins: 14
            text: (vn.sceneIndex + 1) + " / " + vn.sceneCount
            color: "#e9ddc3"
            font.pixelSize: 14
            opacity: 0.8
        }
    }
}
