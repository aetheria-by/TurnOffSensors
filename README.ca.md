### Turn Off Sensors

Desactiva els sensors (càmera i micròfon) automàticament quan la pantalla s'apaga, i els torna a activar quan la pantalla s'encén. També es poden forçar els sensors desactivats amb el botó d'Acció a KernelSU o Magisk.

A diferència de la versió antiga, aquest mòdul no fa servir un fitxer d'estat a `/data/local/tmp`. Consulta el mateix servei `sensor_privacy` per saber si els sensors estan desactivats.

Codis utilitzats, confirmats a l'AIDL `ISensorPrivacyManager` d'AOSP:

| Android | setSensorPrivacy | isSensorPrivacyEnabled |
|---|---|---|
| 10 i 11 | 4 | 3 |
| 12 | 8 | 6 |
| de 13 a 18 | 9 | 6 |

### Ús

1. Instal·leu el ZIP mitjançant KernelSU o Magisk.
2. Reinicieu.
3. Els sensors es desactiven sols quan la pantalla s'apaga.
4. Per forçar els sensors desactivats, obriu el mòdul i toqueu el botó d'Acció. Toqueu-lo de nou per tornar a l'automàtic.

### Crèdits

Adaptació Error 417, basada en [Turn Off Sensors](https://github.com/WhoFoss/TurnOffSensors) de WhoFoss.
