#!/bin/bash
python3 << 'PYTHON'
import subprocess
import time

bars = ["▁", "▂", "▃", "▄", "▅", "▆", "▇", "█"]

try:
    proc = subprocess.Popen(
        ["cava", "-p", "/dev/stdin"],
        stdin=subprocess.PIPE,
        stdout=subprocess.PIPE,
        stderr=subprocess.DEVNULL,
        text=True
    )

    config = """[general]
bars = 12
[output]
method = raw
data_format = ascii
ascii_max_range = 7
[input]
method = pulse
"""
    proc.stdin.write(config)
    proc.stdin.close()

    for line in proc.stdout:
        values = []
        for v in line.strip().split(";"):
            if v.isdigit():
                values.append(int(v))

        # silence detection
        if not values or max(values) == 0:
            print("", flush=True)
            continue

        output = "".join(bars[min(v, 7)] for v in values)
        print(output, flush=True)

except Exception:
    while True:
        time.sleep(0.1)
PYTHON
