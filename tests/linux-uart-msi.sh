#!/bin/sh
# Run inside the M10 guest on the normal ttyS0 console.

uart_irq() {
    awk '
        NR == 1 { cpus = NF; next }
        $1 ~ /^[0-9]+:$/ && $(cpus + 2) == "APLIC-MSI" &&
            $NF ~ /^(serial|ttyS0)$/ {
            count = 0
            for (i = 2; i <= cpus + 1; i++) {
                if ($i !~ /^[0-9]+$/)
                    next
                count += $i
            }
            irq = $1
            total = count
            matches++
        }
        END {
            if (matches != 1)
                exit 1
            printf "%s %.0f\n", irq, total
        }
    ' /proc/interrupts
}

before=$(uart_irq) || { echo "m10-irq: no unique APLIC-MSI UART row"; exit 1; }
echo "m10-irq: baseline $before"
echo "m10-irq=armed"
IFS= read -r probe || exit 1
[ "$probe" = m10-uart-probe ] || exit 1
after=$(uart_irq) || exit 1
echo "m10-irq: after input $after"
[ "${before% *}" = "${after% *}" ] &&
    [ "${after##* }" -gt "${before##* }" ] || exit 1
echo "m10-irq=pass"
