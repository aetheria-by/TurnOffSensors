### Turn Off Sensors

Desliga os sensores (câmera e microfone) automaticamente quando a tela apaga, e liga de novo quando a tela acende. Também dá para forçar os sensores desligados pelo botão de Ação no KernelSU ou Magisk.

Diferente da versão antiga, este módulo não usa arquivo de estado em `/data/local/tmp`. Ele consulta o próprio serviço `sensor_privacy` para saber se os sensores estão desligados.

Códigos usados, confirmados na AIDL `ISensorPrivacyManager` do AOSP:

| Android | setSensorPrivacy | isSensorPrivacyEnabled |
|---|---|---|
| 10 e 11 | 4 | 3 |
| 12 | 8 | 6 |
| 13 a 18 | 9 | 6 |

### Uso

1. Instale o ZIP pelo KernelSU ou Magisk.
2. Reinicie.
3. Os sensores desligam sozinhos quando a tela apaga.
4. Para forçar os sensores desligados, abra o módulo e toque no botão de Ação. Toque de novo para voltar ao automático.

### Créditos

Adaptação Error 417, baseada no [Turn Off Sensors](https://github.com/WhoFoss/TurnOffSensors) de WhoFoss.
