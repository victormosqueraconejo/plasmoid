import QtQuick
import QtQuick.Layouts
import QtQuick.Controls as QQC2
import org.kde.kirigami as Kirigami

Kirigami.FormLayout {
    id: page


    property alias cfg_anioInicio: spinAnioInicio.value
    property alias cfg_mesInicio: spinMesInicio.value
    property alias cfg_diaInicio: spinDiaInicio.value
    property alias cfg_anioObjetivo: spinAnioObjetivo.value
    property alias cfg_mesObjetivo: spinMesObjetivo.value
    property alias cfg_diaObjetivo: spinDiaObjetivo.value

    Kirigami.Separator {
        Kirigami.FormData.label: i18n("Fecha de inicio (0%)")
        Kirigami.FormData.isSection: true
    }

    RowLayout {
        Kirigami.FormData.label: i18n("Fecha:")

        QQC2.SpinBox {
            id: spinDiaInicio
            from: 1; to: 31
            editable: true
        }
        QQC2.SpinBox {
            id: spinMesInicio
            from: 1; to: 12
            editable: true
        }
        QQC2.SpinBox {
            id: spinAnioInicio
            from: 2000; to: 2100
            editable: true
        }
    }

    Kirigami.Separator {
        Kirigami.FormData.label: i18n("Fecha objetivo (100%)")
        Kirigami.FormData.isSection: true
    }

    RowLayout {
        Kirigami.FormData.label: i18n("Fecha:")

        QQC2.SpinBox {
            id: spinDiaObjetivo
            from: 1; to: 31
            editable: true
        }
        QQC2.SpinBox {
            id: spinMesObjetivo
            from: 1; to: 12
            editable: true
        }
        QQC2.SpinBox {
            id: spinAnioObjetivo
            from: 2000; to: 2100
            editable: true
        }
    }
}
