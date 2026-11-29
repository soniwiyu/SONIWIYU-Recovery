#!/system/bin/sh

source /system/bin/mithorium-utils.sh

workaround_gpio_flashlight() {
    if [ -e /sys/class/leds/flashlight/max_brightness ] &&
       [ -e /sys/class/leds/flashlight/brightness ]; then
        echo 1 > /sys/class/leds/flashlight/max_brightness
        echo 0 > /sys/class/leds/flashlight/brightness
    fi
}

MODEL="$(tr -d '\000' < /sys/firmware/devicetree/base/model 2>/dev/null)"

case "$MODEL" in
    "Qualcomm Technologies, Inc. MSM8937-PMI8950 QRD SKU1")
        set_device_codename "land"
        set_device_model "Redmi 3S / 3X"
        start hvdcp_opti
        ;;
    "Qualcomm Technologies, Inc. MSM8917-PMI8937 QRD SKU5")
        if [ -e /sys/class/leds/infrared/transmit ]; then
            set_device_codename "rolex"
            set_device_model "Redmi 4A"
            workaround_gpio_flashlight
        else
            echo "Unsupported MSM8917 variant: only rolex is supported."
            exit 1
        fi
        ;;
    *)
        echo "Unsupported device. SONIWIYU Recovery supports land and rolex only."
        exit 1
        ;;
esac

exit 0
