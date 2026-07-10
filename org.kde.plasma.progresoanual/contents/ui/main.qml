import QtQuick
import QtQuick.Layouts
import QtQuick.Controls as QQC2

import org.kde.plasma.plasmoid
import org.kde.plasma.components as PlasmaComponents
import org.kde.kirigami as Kirigami

PlasmoidItem {
    id: root



    property date fechaInicio: new Date(
        Plasmoid.configuration.anioInicio,
        Plasmoid.configuration.mesInicio - 1,   // JS usa meses 0-11
        Plasmoid.configuration.diaInicio
    )

    property date fechaObjetivo: new Date(
        Plasmoid.configuration.anioObjetivo,
        Plasmoid.configuration.mesObjetivo - 1,
        Plasmoid.configuration.diaObjetivo
    )


    property date fechaActual: new Date()



    property real porcentaje: {
        var msPorDia = 1000 * 60 * 60 * 24
        var totalDias = (fechaObjetivo - fechaInicio) / msPorDia
        var diasTranscurridos = (fechaActual - fechaInicio) / msPorDia

        if (totalDias <= 0) return 0
        var pct = (diasTranscurridos / totalDias) * 100
        return Math.max(0, Math.min(100, pct))
    }

    property string porcentajeTexto: porcentaje.toFixed(2) + "%"


    property int diasRestantes: {
        var msPorDia = 1000 * 60 * 60 * 24
        var restantes = Math.ceil((fechaObjetivo - fechaActual) / msPorDia)
        return Math.max(0, restantes)
    }

    property string diasRestantesTexto: {
        if (diasRestantes === 0) return i18n("¡Hoy!")
        if (diasRestantes === 1) return i18n("1 día restante")
        return i18n("%1 días restantes", diasRestantes)
    }



    function msHastaProximaMedianoche() {
        var ahora = new Date()
        var proximaMedianoche = new Date(
            ahora.getFullYear(), ahora.getMonth(), ahora.getDate() + 1, 0, 0, 5
        )
        return proximaMedianoche - ahora
    }

    Timer {
        id: timerMedianoche
        interval: root.msHastaProximaMedianoche()
        running: true
        repeat: false
        onTriggered: {
            root.fechaActual = new Date()
            interval = root.msHastaProximaMedianoche()
            start()
        }
    }

    compactRepresentation: MouseArea {
        Layout.minimumWidth: Kirigami.Units.gridUnit * 8
        Layout.minimumHeight: Kirigami.Units.gridUnit * 2

        onClicked: Plasmoid.internalAction("configure").trigger()

        RowLayout {
            anchors.centerIn: parent
            spacing: Kirigami.Units.smallSpacing


            PlasmaComponents.Label {
                text: root.porcentajeTexto
                font.bold: true
            }

            PlasmaComponents.Label {
                text: "· " + root.diasRestantesTexto
                opacity: 0.7
            }
        }
    }

    fullRepresentation: ColumnLayout {
        Layout.minimumWidth: Kirigami.Units.gridUnit * 14
        Layout.minimumHeight: Kirigami.Units.gridUnit * 9
        spacing: Kirigami.Units.largeSpacing

        PlasmaComponents.Label {
            Layout.alignment: Qt.AlignHCenter
            text: Qt.formatDate(root.fechaObjetivo, "d 'de' MMMM 'de' yyyy")
            opacity: 0.7
        }

        PlasmaComponents.Label {
            Layout.alignment: Qt.AlignHCenter
            text: root.porcentajeTexto
            font.bold: true
            font.pointSize: Kirigami.Theme.defaultFont.pointSize * 2.5
            color: Kirigami.Theme.highlightColor
        }

        PlasmaComponents.Label {
            Layout.alignment: Qt.AlignHCenter
            text: root.diasRestantesTexto
            opacity: 0.7
        }

        QQC2.ProgressBar {
            Layout.fillWidth: true
            Layout.margins: Kirigami.Units.largeSpacing
            from: 0
            to: 100
            value: root.porcentaje
        }

        PlasmaComponents.Button {
            Layout.alignment: Qt.AlignHCenter
            text: i18n("Cambiar fecha objetivo")
            icon.name: "configure"
            onClicked: Plasmoid.internalAction("configure").trigger()
        }
    }
}
