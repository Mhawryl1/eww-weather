#!/usr/bin/env python3
import json
import subprocess
import sys
import time
from pathlib import Path

eww_cmd = str(Path.home() / ".config" / "eww" / "clock")
color_change = Path(eww_cmd) / "scripts" / "change_color.sh"
argv = sys.argv[1]


def eww_get(var):
    return subprocess.run(
        ["eww", "-c", eww_cmd, "get", var], capture_output=True, text=True
    ).stdout.strip()


def eww_update(*pairs):
    subprocess.run(["eww", "-c", eww_cmd, "update", *pairs])


def to_float(s):
    try:
        return float(s)
    except ValueError:
        return None


time.sleep(4)
while True:
    last_price = to_float(eww_get(f"last-price-{argv}"))
    open_price = to_float(eww_get(f"open-price-{argv}"))
    raw = eww_get(f"exchange-{argv}")
    try:
        price = float(json.loads(raw)["p"])
    except (json.JSONDecodeError, KeyError, TypeError, ValueError):
        time.sleep(0.3)
        continue
    if price is None:
        time.sleep(0.3)
        continue

    if last_price is not None and price != last_price:
        if price < last_price:
            r, g, b = 255, 43, 62
        else:
            r, g, b = 0, 161, 131
        eww_update(
            f"color-red-{argv}={r}",
            f"color-green-{argv}={g}",
            f"color-blue-{argv}={b}",
        )
        subprocess.Popen(
            ["sh", str(color_change), argv],
            stdout=subprocess.DEVNULL,
            stderr=subprocess.DEVNULL,
            start_new_session=True,
        )

    eww_update(f"last-price-{argv}={price}")

    if open_price:
        procentage = (price - open_price) / open_price * 100
        value = price - open_price
        eww_update(
            f"price-day-change-{argv}={value}", f"price-change-{argv}={procentage}"
        )
        time.sleep(0.1)
