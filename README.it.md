### Turn Off Sensors

Disattiva automaticamente i sensori (fotocamera e microfono) quando lo schermo si spegne e li riattiva quando lo schermo si accende. È anche possibile forzare la disattivazione dei sensori tramite il pulsante Azione in KernelSU o Magisk.

A differenza della vecchia versione, questo modulo non usa un file di stato in `/data/local/tmp`. Interroga direttamente il servizio `sensor_privacy` per sapere se i sensori sono disattivati.

Codici usati, confermati nell'AIDL `ISensorPrivacyManager` di AOSP:

| Android | setSensorPrivacy | isSensorPrivacyEnabled |
|---|---|---|
| 10 e 11 | 4 | 3 |
| 12 | 8 | 6 |
| da 13 a 18 | 9 | 6 |

### Uso

1. Installa lo ZIP tramite KernelSU o Magisk.
2. Riavvia.
3. I sensori si disattivano da soli quando lo schermo si spegne.
4. Per forzare la disattivazione dei sensori, apri il modulo e tocca il pulsante Azione. Toccalo di nuovo per tornare alla modalità automatica.

### Crediti

Adattamento Error 417, basato su [Turn Off Sensors](https://github.com/WhoFoss/TurnOffSensors) di WhoFoss.
