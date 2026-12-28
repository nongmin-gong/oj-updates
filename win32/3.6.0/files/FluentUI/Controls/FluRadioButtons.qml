import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import FluentUI 1.0

ColumnLayout {
    default property alias buttons: control.data
    property int currentIndex : -1
    id:control
    onCurrentIndexChanged: {
        for(var i = 0; i < buttons.length; i++){
            var button = buttons[i]
            if(button.checked !== undefined){
                button.checked = false
            }
        }
        var button = buttons[currentIndex]
        if(button && button.checked !== undefined){
            button.checked = true
        }
    }
    Component.onCompleted: {
        for(var i = 0; i < buttons.length; i++){
            var button = buttons[i]
            if(button.clickListener !== undefined){
                button.clickListener = (function(index) {
                    return function() {
                        currentIndex = index
                    }
                })(i)
            }
        }
        currentIndex = 0
    }
}
