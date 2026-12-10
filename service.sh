#!/system/bin/sh
MODDIR="${0%/*}"
MODE_FILE="/data/local/tmp/sensor_privacy_mode"
case "$(getprop ro.build.version.sdk)" in
    29|30) SET_CODE=4; STATE_CODE=3 ;;
    31|32) SET_CODE=8; STATE_CODE=6 ;;
    33|34|35|36|37|38) SET_CODE=9; STATE_CODE=6 ;;
    *) SET_CODE=9; STATE_CODE=6 ;;
esac
sensors_off() {
    out=$(service call sensor_privacy "$STATE_CODE" 2>&1) || return 1
    case "$out" in
        *Parcel*)
            case "$out" in
                *00000001*) return 0 ;;
                *) return 1 ;;
            esac
            ;;
        *) return 1 ;;
    esac
}
wait_for_service() {
    MAX_ATTEMPTS=120
    ATTEMPT=0
    while [ $ATTEMPT -lt $MAX_ATTEMPTS ]; do
        if service list | grep -q "sensor_privacy"; then return 0; fi
        sleep 1
        ATTEMPT=$((ATTEMPT + 1))
    done
    return 1
}
get_screen_state() {
    for BL in /sys/class/leds/lcd-backlight/brightness /sys/class/backlight/*/brightness; do
        if [ -f "$BL" ]; then
            _BRI=$(cat "$BL" 2>/dev/null)
            if [ "${_BRI:-0}" -eq 0 ]; then
                echo "OFF"
            else
                echo "ON"
            fi
            return
        fi
    done
    _PWR=$(dumpsys power 2>/dev/null | grep -E -m1 "mWakefulness=")
    case "$_PWR" in
        *Awake*) echo "ON" ;;
        *) echo "OFF" ;;
    esac
}
lock_sensors() {
    if sensors_off; then
        :
    else
        service call sensor_privacy "$SET_CODE" i32 1
    fi
}
unlock_sensors() {
    if sensors_off; then
        service call sensor_privacy "$SET_CODE" i32 0
    fi
}
echo "AUTO" > "$MODE_FILE"
if ! wait_for_service; then exit 1; fi
PREV_STATE=$(get_screen_state)
if [ "$PREV_STATE" = "OFF" ]; then lock_sensors; fi
while true; do
    CURR_MODE=$(cat "$MODE_FILE" 2>/dev/null || echo "AUTO")
    if [ "$CURR_MODE" = "MANUAL" ]; then
        PREV_STATE="OFF"
        sleep 5
        continue
    fi
    CURR_STATE=$(get_screen_state)
    if [ "$CURR_STATE" = "ON" ] && [ "$PREV_STATE" = "OFF" ]; then
        unlock_sensors
    elif [ "$CURR_STATE" = "OFF" ] && [ "$PREV_STATE" = "ON" ]; then
        lock_sensors
    fi
    PREV_STATE="$CURR_STATE"
    if [ "$CURR_STATE" = "ON" ]; then
        sleep 5
    else
        sleep 2
    fi
done
