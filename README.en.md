### Turn Off Sensors

Turns the sensors (camera and microphone) off automatically when the screen turns off, and back on when the screen turns on. You can also force the sensors off using the Action button in KernelSU or Magisk.

Unlike the old version, this module does not use a state file in `/data/local/tmp`. It queries the `sensor_privacy` service itself to find out whether the sensors are off.

Codes used, confirmed in the AOSP `ISensorPrivacyManager` AIDL:

| Android | setSensorPrivacy | isSensorPrivacyEnabled |
|---|---|---|
| 10 and 11 | 4 | 3 |
| 12 | 8 | 6 |
| 13 to 18 | 9 | 6 |

### Usage

1. Install the ZIP through KernelSU or Magisk.
2. Reboot.
3. The sensors turn off by themselves when the screen turns off.
4. To force the sensors off, open the module and tap the Action button. Tap again to return to automatic mode.

### Credits

Error 417 adaptation, based on [Turn Off Sensors](https://github.com/WhoFoss/TurnOffSensors) by WhoFoss.
