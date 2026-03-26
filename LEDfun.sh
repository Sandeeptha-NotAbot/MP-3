#!/bin/sh

#GPIO base addr

BTN_ADDR = 0x41210000
SW_ADDR  = 0x41220000
LED_ADDR = 0x41200000

while true; do
    BTN = $(devmem $BTN_ADDR)
    SWS = $(devmem $SWS)

    BTN_VAL = $(printf "%d" $BTNS)
    SW_VAL = $(printf "%d" $SWS)

    if ["$BTN_VAL" -eq 0]; then
        devmem $LED_ADDR 32 $SW_VAL

    else
        COUNT = 0
        [$((BTN_VAL & 0x1)) -ne 0] && COUNT = $((COUNT+1))
        [$((BTN_VAL & 0x2)) -ne 0] && COUNT = $((COUNT+1))
        [$((BTN_VAL & 0x4)) -ne 0] && COUNT = $((COUNT+1))
        [$((BTN_VAL & 0x8)) -ne 0] && COUNT = $((COUNT+1))

        if ["$COUNT" -eq 1]; then
            INV = $(((~SW_VAL)&0xFF))
            devmem $LED_ADDR 32 $INV

        else
            devmem $LED_ADDR 32 0xFF
        fi
    fi
    sleep 0.1
done
        