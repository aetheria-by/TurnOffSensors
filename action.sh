#!/system/bin/sh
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
CURR_MODE=$(cat "$MODE_FILE" 2>/dev/null || echo "AUTO")
if [ "$CURR_MODE" = "AUTO" ]; then
    echo "MANUAL" > "$MODE_FILE"
    if sensors_off; then
        :
    else
        service call sensor_privacy "$SET_CODE" i32 1
    fi
else
    echo "AUTO" > "$MODE_FILE"
fi
