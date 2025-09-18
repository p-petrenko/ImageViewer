import QtQuick 2.2
import Sailfish.Silica 1.0
import QtGraphicalEffects 1.0

Dialog {
    id: imageViewerPage

    property string imagePath

    DialogHeader {
        id: dialogHeader

        cancelText: qsTr("Cancel")
    }

    // Два изображения, потому что на ShaderEffect не применяется анимация
    Image {
        id: sourceImageBlackWhite

        source: sourceImage.source
        anchors {
            left: sourceImage.left
            right: sourceImage.right
            top: sourceImage.top
            bottom: sourceImage.bottom
        }
        clip: true
        layer.enabled: true
        layer.effect: ShaderEffect {
            id: grayscaleEffect

            visible: true // Set to false to see the original image
            fragmentShader: "
                    varying highp vec2 qt_TexCoord0;
                    uniform sampler2D source;

                    void main() {
                        lowp vec4 color = texture2D(source, qt_TexCoord0);
                        // Standard formula for luminance-based grayscale
                        lowp float gray = dot(color.rgb, vec3(0.299, 0.587, 0.114));
                        gl_FragColor = vec4(gray, gray, gray, color.a);
                    }
                "
        }
        fillMode: sourceImage.fillMode
    }

    Image {
        id: sourceImage

        opacity: 1.0
        source: imagePath
        anchors {
            left: parent.left
            right: parent.right
            top: parent.top
            bottom: editButtonLayout.top
        }
        clip: true
        fillMode: Image.PreserveAspectFit

        Behavior on opacity { OpacityAnimator { duration: 300 } }
    }

    ButtonLayout {
        id: editButtonLayout

        height: blackWhiteButton.height + Theme.paddingMedium * 2
        anchors.bottom: parent.bottom

        Button {
            id: blackWhiteButton

            text: (sourceImage.opacity == 1) ? qsTr("Black/White") : qsTr("Colored")
            highlightColor: "lightblue"
            onClicked: {
                sourceImage.opacity = (sourceImage.opacity == 1) ? 0 : 1
            }
        }
    }

    backNavigation: true
    forwardNavigation: false
}
