import QtQuick 2.0
import Sailfish.Silica 1.0
import Sailfish.Pickers 1.0

Page {
    objectName: "mainPage"
    allowedOrientations: Orientation.All

    PageHeader {
        id: pageHeader

        title: qsTr("ImageViewer")
        extraContent.children: [
            IconButton {
                objectName: "aboutButton"
                icon.source: "image://theme/icon-m-about"
                anchors.verticalCenter: parent.verticalCenter
                onClicked: pageStack.push(Qt.resolvedUrl("AboutPage.qml"))
            }
        ]
    }

    SilicaFlickable {
        id: mainFlickable

        contentHeight: buttonLayout.height

        anchors {
            top: pageHeader.bottom
            bottom: parent.bottom
            left: parent.left
            right: parent.right
        }

        ButtonLayout {
            id: buttonLayout

            Button {
                id: openImagePickerButton
                text: "Open image"
                onClicked: pageStack.push(imagePickerComponent)
            }
        }
    }

    Component {
        id: imagePickerComponent

        ImagePickerPage {
            id: pickerPage

            onSelectedContentChanged: pageStack.push(Qt.resolvedUrl("./ImageViewerPage.qml"), {
                "imagePath": selectedContentProperties.filePath
            })
        }
    }
}
