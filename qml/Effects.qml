import QtQuick 2.15

Item {
    id: root
    property bool petalsRunning: false
    property bool candleRunning: false

    Repeater {
        model: 24
        Rectangle {
            width: 6 + Math.random() * 6
            height: width
            radius: width / 2
            color: "#f7e2c0"
            opacity: root.petalsRunning ? (0.15 + Math.random() * 0.25) : 0.0

            x: Math.random() * root.width
            y: Math.random() * root.height

            SequentialAnimation on y {
                running: root.petalsRunning
                loops: Animation.Infinite
                NumberAnimation { to: root.height + 40; duration: 8000 + Math.random() * 6000; easing.type: Easing.InOutQuad }
                ScriptAction { script: { y = -40; x = Math.random() * root.width } }
            }

            SequentialAnimation on x {
                running: root.petalsRunning
                loops: Animation.Infinite
                NumberAnimation { to: x + (-60 + Math.random() * 120); duration: 2000 + Math.random() * 3000; easing.type: Easing.InOutSine }
                NumberAnimation { to: x + (-60 + Math.random() * 120); duration: 2000 + Math.random() * 3000; easing.type: Easing.InOutSine }
            }
        }
    }
    Rectangle {
        id: candleGlow
        visible: root.candleRunning
        property real candleX: 0.685
        property real candleY: 0.481

        width: Math.min(parent.width, parent.height) * 0.2
        height: width
        radius: width / 2
        color: "#ffb14a"

        x: parent.width  * candleX - width  / 2
        y: parent.height * candleY - height / 2

        opacity: 0.0

        SequentialAnimation on opacity {
            running: root.candleRunning
            loops: Animation.Infinite
            NumberAnimation { to: 0.08; duration: 130 }
            NumberAnimation { to: 0.10; duration: 240 }
            NumberAnimation { to: 0.06; duration: 360 }
            NumberAnimation { to: 0.12; duration: 280 }
        }
    }
}
