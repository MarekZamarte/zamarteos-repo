import QtQuick 2.12
import Lomiri.Components 1.3

MainView {
    id: root
    objectName: "zamarteosCenter"
    applicationName: "zamarteos.center"
    automaticOrientation: true
    backgroundColor: "#111827"

    width: units.gu(45)
    height: units.gu(80)

    Page {
        title: i18n.tr("ZamarteOS")

        header: PageHeader {
            title: i18n.tr("ZamarteOS")
            StyleHints {
                foregroundColor: "white"
                backgroundColor: "#172554"
            }
        }

        Rectangle {
            anchors.fill: parent
            color: "#111827"

            Column {
                anchors.fill: parent
                anchors.margins: units.gu(3)
                spacing: units.gu(2)

                Label {
                    text: i18n.tr("Witaj w ZamarteOS")
                    color: "white"
                    fontSize: "x-large"
                    font.bold: true
                }

                Label {
                    text: i18n.tr("Ubuntu Touch • Lomiri • Fairphone 4")
                    color: "#93c5fd"
                    fontSize: "medium"
                }

                Rectangle {
                    width: parent.width
                    height: units.gu(0.2)
                    color: "#334155"
                }

                Label {
                    width: parent.width
                    wrapMode: Text.WordWrap
                    color: "#e5e7eb"
                    text: i18n.tr("To pierwsza, niezależna warstwa ZamarteOS. Nie zmienia jądra, sterowników, modemu ani systemu rozmów Ubuntu Touch.")
                }

                Item { width: 1; height: units.gu(1) }

                Label {
                    text: i18n.tr("Zasada projektu")
                    color: "white"
                    font.bold: true
                    fontSize: "large"
                }

                Label {
                    width: parent.width
                    wrapMode: Text.WordWrap
                    color: "#cbd5e1"
                    text: i18n.tr("Lomiri pozostaje głównym środowiskiem. Funkcje ZamarteOS będą dodawane jako osobne, możliwe do usunięcia aplikacje.")
                }

                Item { width: 1; height: units.gu(1) }

                Button {
                    text: i18n.tr("Informacje o systemie")
                    onClicked: infoDialog.open()
                }
            }
        }
    }

    Dialog {
        id: infoDialog
        title: i18n.tr("ZamarteOS Ubuntu FP4")
        text: i18n.tr("Wersja prototypowa 0.1.0\nBaza: Ubuntu Touch 24.04\nInterfejs: Lomiri\nUrządzenie: Fairphone 4 (FP4)\n\nWarstwa systemowa i audio telefonu pozostają pod kontrolą UBports.")
        Button {
            text: i18n.tr("Zamknij")
            onClicked: infoDialog.close()
        }
    }
}
